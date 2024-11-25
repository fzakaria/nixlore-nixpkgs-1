From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glsl_analyzer: fix on x86_64-darwin
Date: Mon, 25 Nov 2024 04:10:20 +0000
Message-ID: <356886.rc1855751964@nixpkgs.nixlore.dev>
In-Reply-To: <356886.rc1855745945@nixpkgs.nixlore.dev>
References: <356886@nixpkgs.nixlore.dev> <356886.rc1855745945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356886#discussion_r1855751964
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glsl_analyzer/package.nix b/pkgs/by-name/gl/glsl_analyzer/package.nix
> @@ -19,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
>      zig_0_13.hook
>    ];
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [

Ah, I do vaguely remember this. Fixed
