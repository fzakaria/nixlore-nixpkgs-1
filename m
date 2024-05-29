From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringfairy: init at 0.1.2-unstable-2024-05-11
Date: Wed, 29 May 2024 14:28:50 +0000
Message-ID: <315199.rc1618996342@nixpkgs.nixlore.dev>
In-Reply-To: <315199.rc1618934096@nixpkgs.nixlore.dev>
References: <315199@nixpkgs.nixlore.dev> <315199.rc1618934096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315199#discussion_r1618996342
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringfairy/package.nix b/pkgs/by-name/ri/ringfairy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  stdenv,
> +  darwin,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "ringfairy";
> +  version = "unstable-2024-05-11";

> Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or YYYY-MM-DD-Build, a commit authored on March 15, 2022 would have version = "0-unstable-2022-03-15".

https://github.com/NixOS/nixpkgs/blob/77874773a16d1c0507ee6a37c83a2da10bc2a276/pkgs/README.md?plain=1#L357
