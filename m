From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cano: init at 0-unstable-2024-3-31
Date: Thu, 04 Apr 2024 10:22:13 +0000
Message-ID: <301435.rc1551406074@nixpkgs.nixlore.dev>
In-Reply-To: <301435.patch.37530bf0280d@nixpkgs.nixlore.dev>
References: <301435@nixpkgs.nixlore.dev> <301435.patch.37530bf0280d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301435#discussion_r1551406074
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cano/package.nix b/pkgs/by-name/ca/cano/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, gnumake
> +, ncurses
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "cano";
> +  version = "unstable-2024-31-3";

```suggestion
  version = "0-unstable-2024-31-3";
```
