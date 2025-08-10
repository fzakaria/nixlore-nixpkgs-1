From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sun, 10 Aug 2025 08:09:36 +0000
Message-ID: <293498.rc2265168885@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc2265167669@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc2265167669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r2265168885
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  appName ? ".",
> +  nativeBuildInputs ? [ ],
> +  sourceRoot ? ".",
> +  ...
> +}@args:
> +
> +let
> +  unpackDmgPkg = makeSetupHook {

You probably should look into https://github.com/NixOS/nixpkgs/pull/147567 this had the implementation of unpkg.
