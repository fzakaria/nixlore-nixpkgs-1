From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-flex_3: inits at version 3.2.11
Date: Tue, 11 Feb 2025 17:58:43 +0000
Message-ID: <381176.rc1951331006@nixpkgs.nixlore.dev>
In-Reply-To: <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev> <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176#discussion_r1951331006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-flex_3/package.nix b/pkgs/by-name/re/re-flex_3/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "out"
> +    "bin"
> +    "dev"
> +  ];
> +
> +  meta = with lib; {
> +    description = "RE/flex is a free and open-source alternative to the fast lexical analyzer Flex";
> +    homepage = "https://www.genivia.com/reflex.html";

add changelog
