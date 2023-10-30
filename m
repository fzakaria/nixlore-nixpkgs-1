From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Mon, 30 Oct 2023 20:26:25 +0000
Message-ID: <264209.c1785982026@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1785982026
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia_x11` is where `libcuda.so` comes from; I don't recall now if it's ok to use `services.xserver.enable` on a headless machine, but if you like to just be explicit, you can keep `config.kernelPackages.nvidia_x11`

P.S. Discourse and NixOS matrix channels provide venues for Q&A discussions
