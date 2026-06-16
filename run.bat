:: 1. Define your environment variables
set MODEL_FILE=E:\2026_05_09\llamacpp\qwen2.5-3b-instruct-q6_k.gguf
@REM set MMPROJ_FILE=C:\Users\Administrator\.lmstudio\models\lmstudio-community\Qwen2.5-VL-3B-Instruct-GGUF\mmproj-model-f16.gguf
set HOST=0.0.0.0
set PORT=8080
set CTX_SIZE=16384
set N_THREADS=4
set N_GPU_LAYERS=-1

:: 2. Execute the server
llama-server.exe ^
    --model        "%MODEL_FILE%" ^
    --host         "%HOST%" ^
    --port         "%PORT%" ^
    --ctx-size     "%CTX_SIZE%" ^
    --threads      "%N_THREADS%" ^
    --n-gpu-layers "%N_GPU_LAYERS%" ^
    --chat-template-file "template.txt" ^
    --flash-attn on ^
    --no-jinja
    
