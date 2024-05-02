From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.30.1 -> 1.49.1
Date: Thu, 02 May 2024 03:25:01 +0000
Message-ID: <308415.rc1587019436@nixpkgs.nixlore.dev>
In-Reply-To: <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
References: <308415@nixpkgs.nixlore.dev> <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308415#discussion_r1587019436
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
> @@ -35,15 +35,15 @@ rustPlatform.buildRustPackage rec {
>    # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
>    RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
>  
> +  doCheck = false;

a comment could be nice about why all tests are disabled
