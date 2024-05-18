From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst: add `updateScript`, run tests
Date: Sat, 18 May 2024 08:29:37 +0000
Message-ID: <312484.rc1605702051@nixpkgs.nixlore.dev>
In-Reply-To: <312484.rc1605396888@nixpkgs.nixlore.dev>
References: <312484@nixpkgs.nixlore.dev> <312484.rc1605396888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312484#discussion_r1605702051
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -46,13 +47,23 @@ rustPlatform.buildRustPackage rec {
>      OPENSSL_NO_VENDOR = true;
>    };
>  
> +  # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
> +  postPatch = ''

Let's merge this PR and refactor it when #312505 has landed.
