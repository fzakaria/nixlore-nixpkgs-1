From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.meraki: 1.39.0 -> 1.41.0
Date: Thu, 21 Dec 2023 02:51:52 +0000
Message-ID: <275704.rc1433394480@nixpkgs.nixlore.dev>
In-Reply-To: <275704.patch.1ffe5063880c@nixpkgs.nixlore.dev>
References: <275704@nixpkgs.nixlore.dev> <275704.patch.1ffe5063880c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275704#discussion_r1433394480
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "meraki";
> -  version = "1.39.0";
> +  version = "1.41.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/meraki/dashboard-api-python/commit/559e4d3edf9be21c4ee2bb4091afe55ba5aa5b5b
