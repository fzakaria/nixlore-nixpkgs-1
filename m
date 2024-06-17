From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cava`: Cava is built without SDL and OpenGL Support
Date: Mon, 17 Jun 2024 23:12:55 +0000
Message-ID: <320129.c2174597370@nixpkgs.nixlore.dev>
In-Reply-To: <320129@nixpkgs.nixlore.dev>
References: <320129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320129#issuecomment-2174597370
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x50F1A `cava` has an attribute to include both SDL2 and OpenGL apparently,

i.e. `cava.override { withSDL2 = true; }`
