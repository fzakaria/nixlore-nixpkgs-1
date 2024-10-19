From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlc: adopt
Date: Sat, 19 Oct 2024 20:29:13 +0000
Message-ID: <349728.rc1807472937@nixpkgs.nixlore.dev>
In-Reply-To: <349728.patch.07e7c2b2bc28@nixpkgs.nixlore.dev>
References: <349728@nixpkgs.nixlore.dev> <349728.patch.07e7c2b2bc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349728#discussion_r1807472937
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  testers,
> +  sqlc,

```suggestion
  versionCheckHook,
```
