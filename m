From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Tue, 25 Jun 2024 00:09:47 +0000
Message-ID: <322042.rc1651788889@nixpkgs.nixlore.dev>
In-Reply-To: <322042.rc1651371137@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev> <322042.rc1651371137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#discussion_r1651788889
X-GitHub-Login: djacu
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

Done!
