From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 12 Jul 2025 13:04:57 +0000
Message-ID: <371092.rc2202622266@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2202498576@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2202498576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2202622266
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -220,6 +239,10 @@ rec {
>      config = "m68k-unknown-linux-gnu";
>    };
>  
> +  m68k-linux-mlibc = {
> +    config = "m68k-unknown-linux-mlibc";
> +  };
> +

I doubt it's used cuz the m68k linux port seems to be broken for some time — it's one of the last things I need to do to finish this up
