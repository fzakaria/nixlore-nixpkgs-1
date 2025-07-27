From: "IliyanKostov9" <IliyanKostov9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: Unable to use camera
Date: Sun, 27 Jul 2025 19:15:22 +0000
Message-ID: <402911.c3124672212@nixpkgs.nixlore.dev>
In-Reply-To: <402911@nixpkgs.nixlore.dev>
References: <402911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402911#issuecomment-3124672212
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Viber nix package is not regularly maintained and there is a bug in the fonts being way too spread, so I recommend to everyone to install Viber via flatpak.
Even with flatpak pkg the camera issue persists, so I suspect that the problem is NixOS related and not application specific (could be due to the dynamic linking to libs like ffmpeg).
