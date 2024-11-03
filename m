From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sun, 03 Nov 2024 01:47:04 +0000
Message-ID: <353232.rc1826886161@nixpkgs.nixlore.dev>
In-Reply-To: <353232.patch.fb8fdae775a8@nixpkgs.nixlore.dev>
References: <353232@nixpkgs.nixlore.dev> <353232.patch.fb8fdae775a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353232#discussion_r1826886161
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -21,11 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    PCRE_CONFIG = "${pcre2.dev}/bin/pcre-config";

There's already this, either fix using it or do what ive done before https://github.com/NixOS/nixpkgs/blob/53029fdf6ae06baff5d0bf627b5a9b9825cc3126/pkgs/by-name/cp/cppcheck/package.nix#L63
