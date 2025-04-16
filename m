From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soularr: init at 0-unstable-2025-04-14
Date: Wed, 16 Apr 2025 03:19:16 +0000
Message-ID: <399031.rc2045928542@nixpkgs.nixlore.dev>
In-Reply-To: <399031.patch.c57f37954928@nixpkgs.nixlore.dev>
References: <399031@nixpkgs.nixlore.dev> <399031.patch.c57f37954928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399031#discussion_r2045928542
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soularr/package.nix b/pkgs/by-name/so/soularr/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    installBin soularr
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Python script that connects Lidarr with Soulseek";
> +    homepage = "https://soularr.net/";

```suggestion
    homepage = "https://soularr.net/";
    downloadPage = "https://github.com/mrusse/soularr";
```
