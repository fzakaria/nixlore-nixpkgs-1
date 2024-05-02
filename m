From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.30.1 -> 1.49.1
Date: Thu, 02 May 2024 03:36:09 +0000
Message-ID: <308415.rc1587024405@nixpkgs.nixlore.dev>
In-Reply-To: <308415.rc1587019436@nixpkgs.nixlore.dev>
References: <308415@nixpkgs.nixlore.dev> <308415.rc1587019436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308415#discussion_r1587024405
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
> @@ -35,15 +35,15 @@ rustPlatform.buildRustPackage rec {
>    # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
>    RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
>  
> +  doCheck = false;

my bad. It's removed.
