From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openai-whisper-cpp with VULKAN support
Date: Sat, 19 Oct 2024 01:45:19 +0000
Message-ID: <349669.c2423443625@nixpkgs.nixlore.dev>
In-Reply-To: <349669@nixpkgs.nixlore.dev>
References: <349669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349669#issuecomment-2423443625
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heres a guide to get you started
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests

You can pretty much copy what cudaSupport is doing but change things to vulkanSupport
After you change the file you can build the package by doing

`nix-build -A openai-whisper-cpp`
