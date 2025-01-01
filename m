From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dam: init at 0-unstable-2024-11-10
Date: Wed, 01 Jan 2025 14:48:11 +0000
Message-ID: <369971.rc1900412128@nixpkgs.nixlore.dev>
In-Reply-To: <369971.patch.d6d82941612c@nixpkgs.nixlore.dev>
References: <369971@nixpkgs.nixlore.dev> <369971.patch.d6d82941612c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369971#discussion_r1900412128
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, fcft
> +, pixman
> +, fetchFromGitea,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "dam";
> +  version = "0";

```suggestion
  version = "0-unstable-11-10";
```
