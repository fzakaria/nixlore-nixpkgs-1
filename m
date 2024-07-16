From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 2.2.1 -> 2.2.2
Date: Tue, 16 Jul 2024 12:36:44 +0000
Message-ID: <327630.rc1679313801@nixpkgs.nixlore.dev>
In-Reply-To: <327630.rc1679253679@nixpkgs.nixlore.dev>
References: <327630@nixpkgs.nixlore.dev> <327630.rc1679253679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327630#discussion_r1679313801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
> @@ -32,19 +32,19 @@ buildPythonPackage rec {
>      sed -i -e "s|workspace.root_path|'/tmp/'|g" tests/*.py
>    '';
>  
> -  propagatedBuildInputs = [
> +  dependencies = [

Yes ! This has been the new standard for a few months now.
