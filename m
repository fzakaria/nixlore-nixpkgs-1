From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sun, 03 Nov 2024 18:01:37 +0000
Message-ID: <353232.rc1827034447@nixpkgs.nixlore.dev>
In-Reply-To: <353232.patch.fb8fdae775a8@nixpkgs.nixlore.dev>
References: <353232@nixpkgs.nixlore.dev> <353232.patch.fb8fdae775a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353232#discussion_r1827034447
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -20,12 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-VlUsiRZLScmbC7hZDzKqUr9481YXVwo0eXT/jy6Fda8=";
>    };
>  
> -  PCRE_CONFIG = "${pcre2.dev}/bin/pcre-config";

Looking at the generated `configure` this should be `PCRE2_CONFIG`
