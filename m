From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add electron-chromedriver
Date: Mon, 08 Jul 2024 08:49:37 +0000
Message-ID: <309387.rc1668246711@nixpkgs.nixlore.dev>
In-Reply-To: <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
References: <309387@nixpkgs.nixlore.dev> <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309387#discussion_r1668246711
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/chromedriver/generic.nix b/pkgs/development/tools/electron/chromedriver/generic.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  tags = {
> +    x86_64-linux = "linux-x64";
> +    aarch64-linux = "linux-arm64";
> +    armv7l-linux = "linux-armv7l";
> +    x86_64-darwin = "darwin-x64";
> +  } // lib.optionalAttrs (lib.versionAtLeast version "11.0.0") {
> +    aarch64-darwin = "darwin-arm64";

```suggestion
    aarch64-darwin = "darwin-arm64";
```
