From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add `passthru.updateScript`
Date: Thu, 26 Jun 2025 08:05:24 +0000
Message-ID: <419919.c3007578901@nixpkgs.nixlore.dev>
In-Reply-To: <419919@nixpkgs.nixlore.dev>
References: <419919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419919#issuecomment-3007578901
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 419919`
> Commit: `efdae41af4177101e6878e74eb1d3620fbfcbe98`
>
> ---
> ### `x86_64-linux`
>
>   :x: 1 package failed to build:
>
>
- whisper-cpp-vulkan
>
>
>
>   :white_check_mark: 2 packages built:
>
>
- galene-stt
>
- whisper-cpp
>
>
>
> ---
>
> Error logs: `x86_64-linux`
>
> whisper-cpp-vulkan
> <pre> 2072 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
>       |                                                                                                     ^~~~~~
> /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2110:48: error: 'matmul_id_bf16_aligned_cm2_data' was not declared in this scope; did you mean 'matmul_id_f16_aligned_cm2_data'?
>  2110 |             CREATE_MM(pipeline_matmul_id_bf16, matmul_id_bf16, , wg_denoms, warptile, vk_mat_mat_id_push_constants, 4)
>       |                                                ^~~~~~~~~~~~~~
> /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2072:143: note: in definition of macro 'CREATE_MM'
>  2072 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
>       |                                                                                                                                               ^~~~~~
> [188/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model-saver.cpp.o
> [189/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/talk-llama.cpp.o
> [190/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-kv-cache-unified.cpp.o
> [191/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-grammar.cpp.o
> [192/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model-loader.cpp.o
> [193/223] Building CXX object examples/CMakeFiles/common.dir/common-whisper.cpp.o
> [194/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-quant.cpp.o
> [195/223] Building CXX object examples/server/CMakeFiles/whisper-server.dir/server.cpp.o
> [196/223] Building CXX object src/CMakeFiles/whisper.dir/whisper.cpp.o
> [197/223] Building CXX object examples/talk-llama/CMakeFiles/whisper-talk-llama.dir/llama-model.cpp.o
> [198/223] Building CXX object ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/ggml-vulkan-shaders.cpp.o
> ninja: build stopped: subcommand failed.</pre>
>
>
>

Probably outdated vulkan headers.
