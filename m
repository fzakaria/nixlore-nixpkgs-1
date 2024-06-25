From: "pastly" <pastly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Tue, 25 Jun 2024 01:14:11 +0000
Message-ID: <321601.rc1651831139@nixpkgs.nixlore.dev>
In-Reply-To: <321601.rc1650189844@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.rc1650189844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1651831139
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, packageOverrides ? self: super: {}
> +}:
> +
> +let
> +  defaultOverrides = [
> +    # override the version of packages pinned in pyproject.toml
> +    (self: super: {
> +      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

Moved, thanks. And thank for your patience.
