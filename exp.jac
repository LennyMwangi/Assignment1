import from byllm { Model, Image }

glob llm = Model(model_name="gpt-4o");

obj MemoryDetails {
    has who: list[str];
    has what: str;
    has where: str;
}
sem MemoryDetails = "Extract people, event, place, and time from a photo";
sem MemoryDetails.who = "Names of people in the photo";  
sem MemoryDetails.what = "What is happening in the scene";
sem MemoryDetails.where = "Location or setting of the photo";

def extract_memory_details(
    image: Image, city: str
) -> MemoryDetails by llm();

with entry {
    img = Image("image.png");
    details = extract_memory_details(img, "Paris");
    print(details);
}