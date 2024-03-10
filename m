From: "lytedev" <lytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.41.1 -> 1.41.2
Date: Sun, 10 Mar 2024 13:44:29 +0000
Message-ID: <294634.rc1518855291@nixpkgs.nixlore.dev>
In-Reply-To: <294634.rc1518851663@nixpkgs.nixlore.dev>
References: <294634@nixpkgs.nixlore.dev> <294634.rc1518851663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294634#discussion_r1518855291
X-GitHub-Login: lytedev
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

Correct. In the PR description, I included:

> Formatted changed files with nixpkgs-fmt

I know it isn't in the document, but I was trying to keep things consistent. If this is a friction point, definitely let me know and I will avoid formatting files this way in the future.

Thank you for the review!
