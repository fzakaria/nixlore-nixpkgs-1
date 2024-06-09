From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.38 -> 0.40
Date: Sun, 09 Jun 2024 17:54:12 +0000
Message-ID: <297531.rc1632360335@nixpkgs.nixlore.dev>
In-Reply-To: <297531.patch.5693946bb4d9@nixpkgs.nixlore.dev>
References: <297531@nixpkgs.nixlore.dev> <297531.patch.5693946bb4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297531#discussion_r1632360335
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/synlig.nix b/pkgs/development/compilers/yosys/plugins/synlig.nix
> @@ -97,5 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license     = licenses.asl20;
>      maintainers = with maintainers; [ hzeller ];
>      platforms   = platforms.all;
> +    broken      = true; # Does not compile with yosys 0.39

In #318592, I narrowed this to be more explicit with the specific version at hand, but this is also good.
