From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexigif: init at 2018.11a
Date: Mon, 13 Jul 2026 11:14:27 +0000
Message-ID: <411281.rc3570156934@nixpkgs.nixlore.dev>
In-Reply-To: <411281.patch.e019f53192ac@nixpkgs.nixlore.dev>
References: <411281@nixpkgs.nixlore.dev> <411281.patch.e019f53192ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411281#discussion_r3570156934
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexigif/package.nix b/pkgs/by-name/fl/flexigif/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchgit,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +stdenv.mkDerivation {
> +  pname = "flexigif";
> +  version = "2018.11a";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Required for new packages
