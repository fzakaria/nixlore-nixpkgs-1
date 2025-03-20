From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: os-prober: Segmentation fault during nixos-rebuild switch
Date: Thu, 20 Mar 2025 08:43:54 +0000
Message-ID: <391308.c2739604963@nixpkgs.nixlore.dev>
In-Reply-To: <391308@nixpkgs.nixlore.dev>
References: <391308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391308#issuecomment-2739604963
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c9eaf6a082c3524f7d765836b1a1edafad6f3da6/pkgs/tools/misc/grub/default.nix#L152

Might be the 4 patches following this line
