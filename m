From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Sat, 03 Aug 2024 01:01:24 +0000
Message-ID: <323686.rc1702423648@nixpkgs.nixlore.dev>
In-Reply-To: <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1702423648
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv, fetchFromGitHub, writeText }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "STC";
> +  version = "v4.2";

*The version attribute must start with a digit e.g., "0.3.1rc2"*

```suggestion
  version = "4.2";
```
