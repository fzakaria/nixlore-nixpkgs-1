From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moon: modernize, 1.34.3 -> 1.35.0, move to by-name
Date: Wed, 23 Apr 2025 01:41:17 +0000
Message-ID: <400259.rc2055120419@nixpkgs.nixlore.dev>
In-Reply-To: <400259.patch.0790ac9ce71f@nixpkgs.nixlore.dev>
References: <400259@nixpkgs.nixlore.dev> <400259.patch.0790ac9ce71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400259#discussion_r2055120419
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  openssl,
> +  pkg-config,
> +  versionCheckHook,
> +  nix-update-script,

```suggestion
  nix-update-script,
  installShellFiles,
```
