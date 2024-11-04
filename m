From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 10:55:32 +0000
Message-ID: <353607.rc1827545207@nixpkgs.nixlore.dev>
In-Reply-To: <353607.patch.5a37bac414ff@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev> <353607.patch.5a37bac414ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#discussion_r1827545207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +      icu
> +      fontconfig
> +      libiconv
> +      stylua
> +      typos
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit

A "buildInput".
