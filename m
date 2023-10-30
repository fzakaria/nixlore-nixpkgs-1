From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Mon, 30 Oct 2023 00:30:25 +0000
Message-ID: <264209.c1784301777@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1784301777
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you! I assume I still need `cudatoolkit` in my `systemPackages`, right? About enabling `cudaSupport`, I've already enabled that and let it go through that whole process, so I think I'll just leave it enabled. About changing the `linuxPackages.nvidia_x11`, how is that to be done exactly? Do I just swap `linuxPackages.nvidia_x11` for `config.hardware.opengl.package.nvidia_x11` in the exact same spot?
