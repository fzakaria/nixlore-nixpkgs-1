From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: 3.4.0 -> 3.4.1 + 4.0.0; rofi-emoji-wayland: init
Date: Wed, 24 Jul 2024 17:07:20 +0000
Message-ID: <329531.rc1690160252@nixpkgs.nixlore.dev>
In-Reply-To: <329531.rc1689978109@nixpkgs.nixlore.dev>
References: <329531@nixpkgs.nixlore.dev> <329531.rc1689978109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329531#discussion_r1690160252
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-emoji/default.nix b/pkgs/applications/misc/rofi-emoji/default.nix
> @@ -15,61 +15,58 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-tF3yAKRUix+if+45rxg5vq83Pu33TQ6oUKWPIs/l4X0=";
> -  };
> +    src = fetchFromGitHub {
> +      owner = "Mange";
> +      repo = pname;
> +      rev = "v${version}";
> +      hash = sha256;

I'll change this!

I copied this pattern from some other `versions.nix` files. I assume I should not do the same change everywhere, but I'm raising it anyway in case it's something you want. :-)
(In a separate commit, of course)
