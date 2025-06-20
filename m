From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 00:01:16 +0000
Message-ID: <417811.rc2157800722@nixpkgs.nixlore.dev>
In-Reply-To: <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2157800722
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -8,6 +8,7 @@
>    python3,
>    rustc,
>    rustPlatform,
> +  stdenv,

```suggestion
```
