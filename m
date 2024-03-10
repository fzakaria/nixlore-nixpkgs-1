From: "lytedev" <lytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.41.1 -> 1.41.2
Date: Sun, 10 Mar 2024 20:08:16 +0000
Message-ID: <294634.rc1518972445@nixpkgs.nixlore.dev>
In-Reply-To: <294634.rc1518851663@nixpkgs.nixlore.dev>
References: <294634@nixpkgs.nixlore.dev> <294634.rc1518851663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294634#discussion_r1518972445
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

Thank you for the response! One clarification request: the same PR but as two commits is preferred, or two PRs with the different commits?

Appreciate your time very much!
