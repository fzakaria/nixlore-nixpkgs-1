From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.busylight-for-humans: 0.33.2 -> 0.33.3
Date: Sun, 30 Mar 2025 15:05:55 +0000
Message-ID: <394286.rc2020180077@nixpkgs.nixlore.dev>
In-Reply-To: <394286.patch.579639bfec84@nixpkgs.nixlore.dev>
References: <394286@nixpkgs.nixlore.dev> <394286.patch.579639bfec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394286#discussion_r2020180077
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "busylight-for-humans";
> -  version = "0.33.2";
> +  version = "0.33.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
