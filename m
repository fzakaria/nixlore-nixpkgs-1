From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: golang code removal
Date: Mon, 29 Jan 2024 05:49:04 +0000
Message-ID: <284636.rc1469103374@nixpkgs.nixlore.dev>
In-Reply-To: <284636.patch.28077c7e2473@nixpkgs.nixlore.dev>
References: <284636@nixpkgs.nixlore.dev> <284636.patch.28077c7e2473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284636#discussion_r1469103374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -17,108 +11,24 @@
> [...]
> -, zlib
> -, libiconv
> -, Security
>  , IOKit
> +, Security
>  , CoreServices
>  , CoreFoundation
> +, capnproto

These were added but not used.
