From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 138.0.7204.100 -> 138.0.7204.157
Date: Wed, 16 Jul 2025 08:46:27 +0000
Message-ID: <425548.c3077585336@nixpkgs.nixlore.dev>
In-Reply-To: <425548@nixpkgs.nixlore.dev>
References: <425548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425548#issuecomment-3077585336
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium-unwrapped fails build:

`FAILED: gen/v8/embedded.S snapshot_blob.bin 
python3 ../../v8/tools/run.py ./mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling --target_os=linux --target_arch=arm64 --embedded_src gen/v8/embedded.S --predictable --no-use-ic --turbo-elide-frames --embedded_variant Default --random-seed 314159265 --startup_blob snapshot_blob.bin --no-native-code-counters --concurrent-builtin-generation --concurrent-turbo>
Return code is -5`
