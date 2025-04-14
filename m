From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokbisw: init at 2.0.1
Date: Mon, 14 Apr 2025 20:57:35 +0000
Message-ID: <390096.rc2042916634@nixpkgs.nixlore.dev>
In-Reply-To: <390096.patch.c6ade62fdbfe@nixpkgs.nixlore.dev>
References: <390096@nixpkgs.nixlore.dev> <390096.patch.c6ade62fdbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390096#discussion_r2042916634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokbisw/package.nix b/pkgs/by-name/au/autokbisw/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mkdir -p $out/bin
> +    cp $(swiftpmBinPath)/autokbisw $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Automatic keyboard input language switching for macOS.";

```suggestion
    description = "Automatic keyboard input language switching for macOS";
```
