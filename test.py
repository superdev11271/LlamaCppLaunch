from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:8080/v1",
    api_key="not-needed"
)

response = client.chat.completions.create(
    model="local-model",
    messages=[
        {"role": "system", "content": "You are a financial advisor. Answer the following questions."},
        {"role": "user", "content": "what can you do?"}
    ]
)

print(response.choices[0].message.content)