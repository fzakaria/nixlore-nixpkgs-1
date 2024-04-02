From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 02 Apr 2024 16:40:04 +0000
Message-ID: <279789.c2032545580@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2032545580
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@meutraa thanks for the idea, I have added `hardware.display.edid.applyAtRuntime` and `hardware.display.edid.applyWithKernelParameters` to work around `drm.edid_firmware=` failures such as those happening right now.

Works well enough as a fallback: https://github.com/nazarewk-iac/nix-configs/commit/b77e720d72ac1274e4ee274e4a04c5cfefb44a56
