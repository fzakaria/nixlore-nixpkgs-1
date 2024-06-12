From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rdio-scanner: init at 6.6.3
Date: Wed, 12 Jun 2024 08:19:49 +0000
Message-ID: <319249.rc1636029656@nixpkgs.nixlore.dev>
In-Reply-To: <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev> <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249#discussion_r1636029656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdio-scanner/package.nix b/pkgs/by-name/rd/rdio-scanner/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postUnpack = ''
> +    cp -r ${rdio-scanner-client}/webapp .
> +  '';
> +  postInstall = ''
> +    mv $out/bin/server $out/bin/rdio-scanner
> +  '';
> +  meta = {
> +    description = "The perfect software-defined radio companion.";

```suggestion
    description = "Perfect software-defined radio companion";
```
see contributing guide about meta.description
