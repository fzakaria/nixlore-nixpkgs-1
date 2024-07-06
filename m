From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.notifications-android-tv: 1.0.0 -> 1.2.2
Date: Sat, 06 Jul 2024 20:23:10 +0000
Message-ID: <322493.rc1667432912@nixpkgs.nixlore.dev>
In-Reply-To: <322493.patch.01d721bc8653@nixpkgs.nixlore.dev>
References: <322493@nixpkgs.nixlore.dev> <322493.patch.01d721bc8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322493#discussion_r1667432912
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -12,15 +12,15 @@
>  
>  buildPythonPackage rec {
>    pname = "notifications-android-tv";
> -  version = "1.0.0";
> +  version = "1.2.2";
>    format = "pyproject";
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
