From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: using software graphics instead of dedicated GPU
Date: Tue, 01 Apr 2025 09:58:04 +0000
Message-ID: <382971.c2768830112@nixpkgs.nixlore.dev>
In-Reply-To: <382971@nixpkgs.nixlore.dev>
References: <382971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382971#issuecomment-2768830112
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The screenshot you sent says it's rendering on your iGPU, not software rendering.
That is still not the way it's supposed to be, but a different problem.
It says "AMD Radeon Graphics (radeonsi, raphael_mendocino, ...)" at the top right in the F3 screen.
Software rendering would use Mesa's llvmpipe, not radeonsi.

Do you have a need for the iGPU? Otherwise I would suggest to disable it in your BIOS.
