From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Mon, 29 Apr 2024 14:21:57 +0000
Message-ID: <298641.rc1583176930@nixpkgs.nixlore.dev>
In-Reply-To: <298641.patch.4ad89957373b@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev> <298641.patch.4ad89957373b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#discussion_r1583176930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/changefinder/default.nix b/pkgs/development/python-modules/changefinder/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, wheel
> +, numpy
> +, scipy
> +, statsmodels
> +, nose
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage {
```
