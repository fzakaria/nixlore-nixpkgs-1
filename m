From: "ForceConstant" <ForceConstant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cava`: Cava is built without SDL and OpenGL Support
Date: Tue, 09 Jul 2024 13:00:08 +0000
Message-ID: <320129.c2217680267@nixpkgs.nixlore.dev>
In-Reply-To: <320129@nixpkgs.nixlore.dev>
References: <320129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320129#issuecomment-2217680267
X-GitHub-Login: ForceConstant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @0x50F1A `cava` has an attribute to include both SDL2 and OpenGL apparently,
> 
> i.e. `cava.override { withSDL2 = true; }`

Can you explain where to use this option? As I don't actually see it as part of cava.
