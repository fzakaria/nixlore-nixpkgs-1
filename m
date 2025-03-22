From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 11:01:10 +0000
Message-ID: <389975.rc2008747623@nixpkgs.nixlore.dev>
In-Reply-To: <389975.rc2008741319@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.rc2008741319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008747623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.unittestCheckHook

I might be wrong, but some maintainer once told me that `pytestCheckHook` is preferred when possible. No change has to be done upstream.

Wdyt @SuperSandro2000?
