From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Mon, 24 Jun 2024 17:17:35 +0000
Message-ID: <322042.rc1651371137@nixpkgs.nixlore.dev>
In-Reply-To: <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.patch.968cbb1fb658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1651371137
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -49,14 +54,59 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    assertpy
> +    psutil
> +    torchvision
> +    webdataset

nit: alphabetize
