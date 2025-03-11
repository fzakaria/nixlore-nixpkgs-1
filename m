From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xunlei-uos: init at 1.0.0.5
Date: Tue, 11 Mar 2025 22:40:23 +0000
Message-ID: <372432.rc1990218423@nixpkgs.nixlore.dev>
In-Reply-To: <372432.patch.18bda7155993@nixpkgs.nixlore.dev>
References: <372432@nixpkgs.nixlore.dev> <372432.patch.18bda7155993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372432#discussion_r1990218423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "Download manager supporting HTTP, FTP, BitTorrent, and eDonkey network protocols";
> +      homepage = "https://www.xunlei.com";
> +      license = lib.licenses.unfree;

```suggestion
      license = lib.licenses.unfree;
      maintainers = [ lib.maintainers.linuxwhata ];
```
