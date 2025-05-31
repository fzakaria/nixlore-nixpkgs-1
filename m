From: "Bright-Shard" <Bright-Shard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tuned
Date: Sat, 31 May 2025 05:28:44 +0000
Message-ID: <305919.c2924345970@nixpkgs.nixlore.dev>
In-Reply-To: <305919@nixpkgs.nixlore.dev>
References: <305919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305919#issuecomment-2924345970
X-GitHub-Login: Bright-Shard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's useful to anyone else, I got TuneD working in my personal NixOS config -

Package: https://github.com/Bright-Shard/nixos-config/blob/main/modules/tuned.pkg.nix
NixOS module: https://github.com/Bright-Shard/nixos-config/blob/main/modules/tuned.nix
Example profiles: https://github.com/Bright-Shard/nixos-config/blob/80bc9643dda8b0f80daaff1cf5e1c8933fba6c81/hosts/sparkle/default.nix#L19-L78

Unsure if it's 100% functional. I know there's some features like GRUB integration that I definitely didn't set up to work properly. But I can create and switch power profiles and all the profile options I've tried seem to work.
