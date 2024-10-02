From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.keras: remove tf-keras dependency
Date: Wed, 02 Oct 2024 14:00:12 +0000
Message-ID: <345793.rc1784586115@nixpkgs.nixlore.dev>
In-Reply-To: <345793.rc1784556241@nixpkgs.nixlore.dev>
References: <345793@nixpkgs.nixlore.dev> <345793.rc1784556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345793#discussion_r1784586115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -19,16 +18,15 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "keras";
>    version = "3.5.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> -

> We have removed it in the past for versions that are way out of range of what we support in tree.

This was indeed my rationale. 3.9 being 2 versions below 3.11, I thought legit removing it.
