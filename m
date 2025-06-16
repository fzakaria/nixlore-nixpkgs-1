From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biplanes-revival: init at 1.2.1
Date: Mon, 16 Jun 2025 03:58:33 +0000
Message-ID: <416836.rc2149001105@nixpkgs.nixlore.dev>
In-Reply-To: <416836.patch.6234470acaa8@nixpkgs.nixlore.dev>
References: <416836@nixpkgs.nixlore.dev> <416836.patch.6234470acaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416836#discussion_r2149001105
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biplanes-revival/package.nix b/pkgs/by-name/bi/biplanes-revival/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "BiplanesRevival";
> +    description = "An old cellphone arcade recreated for PC";
> +    homepage = "https://regular-dev.org/biplanes-revival";
> +    changelog = "https://github.com/regular-dev/biplanes-revival/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/regular-dev/biplanes-revival/blob/293b393991c599ee86b8f51b9fa6ce5fed429860/flatpak-data/org.regular_dev.biplanes_revival.metainfo.xml#L9
