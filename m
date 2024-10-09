From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Wed, 09 Oct 2024 19:14:36 +0000
Message-ID: <347284.rc1794097287@nixpkgs.nixlore.dev>
In-Reply-To: <347284.rc1794067824@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.rc1794067824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1794097287
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  nodejs_20,
> +  git,
> +  pnpm_8,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

Isn't this required for following to work?

```nix
   rev = "server-v${version}";
```
