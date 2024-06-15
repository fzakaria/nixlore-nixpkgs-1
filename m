From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pest-ide-tools: remove openssl dependency & MIT license
Date: Sat, 15 Jun 2024 15:48:16 +0000
Message-ID: <320064.rc1641260527@nixpkgs.nixlore.dev>
In-Reply-To: <320064.patch.0745ccb66b71@nixpkgs.nixlore.dev>
References: <320064@nixpkgs.nixlore.dev> <320064.patch.0745ccb66b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320064#discussion_r1641260527
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pest-ide-tools/default.nix b/pkgs/development/tools/misc/pest-ide-tools/default.nix
> @@ -33,7 +28,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "IDE support for Pest, via the LSP";
>      homepage = "https://pest.rs";
> -    license = with licenses; [ mit asl20 ];
> +    license = with licenses; [ asl20 ];

It's probably not a big deal, but I think I would consider the license change and the dependency change to be two different changes, warranting two different commits.
