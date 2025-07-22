From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Tue, 22 Jul 2025 12:52:55 +0000
Message-ID: <425419.rc2222441229@nixpkgs.nixlore.dev>
In-Reply-To: <425419.patch.496365ec6d03@nixpkgs.nixlore.dev>
References: <425419@nixpkgs.nixlore.dev> <425419.patch.496365ec6d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425419#discussion_r2222441229
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -31,7 +31,6 @@ let
>      pnpmDeps = pnpm.fetchDeps {
>        inherit pname version src;
>        hash = "sha256-xXVsjAXmrsOp+mXrYAxSKz4vX5JApLZ+Rh6hrYlnJDI=";
> -      fetcherVersion = 1;

I think you accidentally deleted this
