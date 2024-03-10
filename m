From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.41.1 -> 1.41.2
Date: Sun, 10 Mar 2024 13:51:43 +0000
Message-ID: <294634.rc1518859865@nixpkgs.nixlore.dev>
In-Reply-To: <294634.rc1518851663@nixpkgs.nixlore.dev>
References: <294634@nixpkgs.nixlore.dev> <294634.rc1518851663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294634#discussion_r1518859865
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -40,8 +40,8 @@ rustPlatform.buildRustPackage rec {
>      installShellFiles
>    ];
>    buildInputs = lib.optionals stdenv.isDarwin (
> -    [ libiconv darwin.libobjc ] ++
> -    (with darwin.apple_sdk_11_0.frameworks; [
> +    [ libiconv darwin.libobjc ]
> +    ++ (with darwin.apple_sdk_11_0.frameworks; [

Hey, thanks for getting back to me!

Just wanted to say I appreciated the effort to keep the codebase clean. I went ahead and merged the PR since those changes were minor anyway. For future updates, it'd be great if we could keep commits a bit more focused, scoped - one for the update itself and another for any formatting.

Keeps things super clear for everyone. Thanks again for the work!
