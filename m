From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.logbook: 1.7.0.post0 -> 1.8.0
Date: Tue, 10 Dec 2024 14:00:36 +0000
Message-ID: <363475.rc1878150491@nixpkgs.nixlore.dev>
In-Reply-To: <363475.patch.32c008dfa241@nixpkgs.nixlore.dev>
References: <363475@nixpkgs.nixlore.dev> <363475.patch.32c008dfa241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363475#discussion_r1878150491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
> @@ -16,16 +16,16 @@
>  
>  buildPythonPackage rec {
>    pname = "logbook";
> -  version = "1.7.0.post0";
> +  version = "1.8.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
