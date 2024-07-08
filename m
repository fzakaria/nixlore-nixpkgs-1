From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add electron-chromedriver
Date: Mon, 08 Jul 2024 09:00:18 +0000
Message-ID: <309387.rc1668262170@nixpkgs.nixlore.dev>
In-Reply-To: <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
References: <309387@nixpkgs.nixlore.dev> <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309387#discussion_r1668262170
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/chromedriver/generic.nix b/pkgs/development/tools/electron/chromedriver/generic.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +version: hashes:
> +let
> +  pname = "electron-chromedriver";
> +
> +  meta = with lib; {
> +    homepage = "https://www.electronjs.org/";
> +    description = "A WebDriver server for running Selenium tests on Chrome";

```suggestion
    description = "WebDriver server for running Selenium tests on Chrome";
```
