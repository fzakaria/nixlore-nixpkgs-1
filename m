From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perlless: correct documented warning
Date: Sun, 21 Jul 2024 18:17:12 +0000
Message-ID: <328513.rc1685789151@nixpkgs.nixlore.dev>
In-Reply-To: <328513.patch.750663add93e@nixpkgs.nixlore.dev>
References: <328513@nixpkgs.nixlore.dev> <328513.patch.750663add93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328513#discussion_r1685789151
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
> @@ -1,6 +1,5 @@
> -# WARNING: If you enable this profile, you will NOT be able to switch to a new
> -# configuration and thus you will not be able to rebuild your system with
> -# nixos-rebuild!
> +# WARNING: If you enable this profile, you will NOT be able to use nixos-rebuild!

With stc-ng you will actually be able to use nixos-rebuild because nixos-rebuild is just a bash script! So you could remove the entire comment.
