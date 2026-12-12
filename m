From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.rccl: build with MSCCL++
Date: Sat, 12 Dec 2026 03:21:12 +0000
Message-ID: <600067.c7643298633@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067#issuecomment-7643298633
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212032112.0RwUuKh3sL5obn4nPambrJNEyktFBqySVeJcJ5WV_us@z>

`ieda` and `vllm` are broken on master

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600067 --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`
Commit: `90ce27f8a924816b831bbb66b73bb340441597d4`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- babeldoc
- local-ai
- mistral-inference
- opensplatWithCuda
- tebreak

  ❌ 2 packages failed to build:

- ieda
- vllm

  ✅ 118 packages built:

- adoptopenjdk-icedtea-web
- aclpubcheck
- adscan
- aitrack
- aider-chat-with-help
- backgroundremover
- calibre
- calibre-no-speech
- aider-chat-full
- cgt-calc
- colmap
- colmapWithCuda
- contact
- comfyui
- credsweeper
- crewai
- crow-translate
- deface
- docling
- convertx
- easyocr
- docling-serve
- fcitx5-vinput
- firefox
- firefox-devedition
- firefox-devedition-unwrapped
- firefox-esr (firefox-esr-153)
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- firefox-mobile
- firefox-unwrapped
- firefoxpwa
- firefoxpwa-unwrapped
- fotema
- eyewitness
- alpaca
- handy
- heretic
- hieroglyphic
- headroom
- hns
- frigate
- hyprwhspr-rs
- icm
- hindsight-api-slim
- kikoplay
- kirocrew
- lacus
- humanbound
- immich-ml
- librewolf-unwrapped
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- magika
- magika-cli
- maia3
- markitdown
- markitdown-mcp
- meshtastic
- minari
- mokuro
- monado
- libretranslate
- murmure
- librewolf
- novalist
- newelle
- obs-studio-plugins.obs-backgroundremoval
- ollaya
- onnxruntime
- open-webui
- openai-whisper
- openseeface
- opensplat (opensplatWithRocm)
- music-assistant
- optiland
- owocr
- pandera
- obliteratus
- piper-phonemize
- piper-tts
- plamo-translate
- pocket-tts
- rabbit-ng
- rapidraw
- rclip
- opentrack
- rlama
- rocmPackages.rccl (rocmPackages_7.rccl)
- rocmPackages.rocprofiler-sdk (rocmPackages_7.rocprofiler-sdk)
- seagoat
- sherpa-onnx
- sitespeed-io
- smbcrawler
- tabbyapi
- paperless-ngx
- thunderbird (thunderbird-latest)
- thunderbird-153 (thunderbird-esr)
- thunderbird-153-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-153, thunderbirdPackages.thunderbird-esr)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- tocpdf
- tts
- ultralytics
- unbook
- unstructured-api
- vcmi
- rembg
- tests.home-assistant-components.tami4
- voxtype-onnx
- vtk_9_6
- whisper-ctranslate2
- whisperx
- witnessme
- wyoming-faster-whisper
- wyoming-piper
- vectorcode
- vimPlugins.vectorcode-nvim

---

ieda
<pre>      |                 ~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/database/manager/builder/verilog_builder/verilog_read.cpp:1021:19: note: &#x27;net_expr_verilog_id&#x27; was declared here
 1021 |             void* net_expr_verilog_id;
      |                   ^~~~~~~~~~~~~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/database/manager/builder/verilog_builder/verilog_read.cpp:958:29: warning: &#x27;net_id&#x27; may be used uninitialized [-Wmaybe-uninitialized]
  958 |               if (rust_is_id(net_id)) {
      |                   ~~~~~~~~~~^~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/database/manager/builder/verilog_builder/verilog_read.cpp:952:21: note: &#x27;net_id&#x27; was declared here
  952 |               void* net_id;
      |                     ^~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/database/manager/builder/verilog_builder/verilog_read.cpp:911:31: warning: &#x27;net_id&#x27; may be used uninitialized [-Wmaybe-uninitialized]
  911 |                 if (rust_is_id(net_id)) {
      |                     ~~~~~~~~~~^~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/database/manager/builder/verilog_builder/verilog_read.cpp:904:23: note: &#x27;net_id&#x27; was declared here
  904 |                 void* net_id;
      |                       ^~~~~~
[258/1238] Building CXX object src/database/manager/parser/liberty/CMakeFiles/liberty.dir/Lib.cc.o
[259/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/cutlayer_parser.cpp.o
[260/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/routinglayer_parser.cpp.o
ninja: build stopped: subcommand failed.</pre>
