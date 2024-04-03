From: "delyan-kirov" <delyan-kirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config duplicates multiple same mounted drives causing error during system building
Date: Wed, 03 Apr 2024 20:49:49 +0000
Message-ID: <283889.c2035561493@nixpkgs.nixlore.dev>
In-Reply-To: <283889@nixpkgs.nixlore.dev>
References: <283889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283889#issuecomment-2035561493
X-GitHub-Login: delyan-kirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is OK to do, but manually deleting the multiple entries in `hardware-configuration.nix` will let you run `nixos-install`.
