From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 05 Nov 2024 07:02:48 +0000
Message-ID: <306767.c2456389155@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2456389155
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's 100% NOT clean-room reverse engineered because the original decompilation project ([n64decomp/perfect_dark](https://github.com/n64decomp/perfect_dark)) goal was to be able to recreate from source (C code) the ROM binary exactly, byte for byte.

I think my understanding for "clean-room" might be different from yours — in my very non-lawyerish opinion, if the source code is developed without reference of the copyrighted source material (i.e. Nintendo's source code) then it's still clean, since there's no way to prove that it's the sole form of the source code that's able to compile down to the machine code found on the ROM. 

For an example outside of video games, nouveau, the FOSS NVIDIA driver, heavily utilizes reverse-engineering what the proprietary NVIDIA drivers are doing by comparing GPU states, and yet it is still undoubtedly free software. I don't really believe that a piece of code has to be unfree just because it was engineered to produce an identical output as unfree code — the source provenance is what's key here, not the end result.

Obviously, no legal battle has been fought over this yet, but other major video game reverse-engineering projects (e.g. Minecraft modding) have remained on Nixpkgs without major issues. Let's not forget that Nintendo is Nintendo though...
