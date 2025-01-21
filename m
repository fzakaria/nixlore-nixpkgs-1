From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Tue, 21 Jan 2025 13:11:52 +0000
Message-ID: <365033.c2604698560@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2604698560
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodfersou According to https://logs.ofborg.org/?attempt_id=d3509326-6aa2-439d-a4a1-7388ad8189a1&key=nixos%2Fnixpkgs.365033, it doesn't even build for x86_64-darwin...
```
FAILED: src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o 
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/bin/clang++ -Dwhisper_coreml_EXPORTS -I/tmp/nix-build-whisper-cpp-1.7.2.drv-0/source/src/. -F/nix/store/6fb3yzhx0dlhzjk8s1mwkmn505yqbmmb-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -O3 -DNDEBUG -isysroot /nix/store/6fb3yzhx0dlhzjk8s1mwkmn505yqbmmb-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -fPIC -fobjc-arc -MD -MT src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o -MF src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o.d -o src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o -c /tmp/nix-build-whisper-cpp-1.7.2.drv-0/source/src/coreml/whisper-encoder.mm
In file included from /tmp/nix-build-whisper-cpp-1.7.2.drv-0/source/src/coreml/whisper-encoder.mm:6:
/tmp/nix-build-whisper-cpp-1.7.2.drv-0/source/src/coreml/whisper-encoder-impl.h:8:9: fatal error: 'CoreML/CoreML.h' file not found
#import <CoreML/CoreML.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
```
