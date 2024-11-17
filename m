From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homer: init at 24.04.1
Date: Sun, 17 Nov 2024 17:25:44 +0000
Message-ID: <315813.rc1845544302@nixpkgs.nixlore.dev>
In-Reply-To: <315813.patch.b7d4c8ed8527@nixpkgs.nixlore.dev>
References: <315813@nixpkgs.nixlore.dev> <315813.patch.b7d4c8ed8527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315813#discussion_r1845544302
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out/lib
> +    cp -R ./dist/* $out/lib/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A full static html/js dashboard, based on a simple yaml configuration file";

```suggestion
    description = "Static html/js dashboard, based on a simple yaml configuration file";
```
