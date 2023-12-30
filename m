From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: init at 0.6.1
Date: Sat, 30 Dec 2023 18:17:43 +0000
Message-ID: <277746.rc1438675450@nixpkgs.nixlore.dev>
In-Reply-To: <277746.patch.67d6a417bf07@nixpkgs.nixlore.dev>
References: <277746@nixpkgs.nixlore.dev> <277746.patch.67d6a417bf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277746#discussion_r1438675450
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    cryfs
> +  ];
> +
> +  meta = with lib; {
> +    description = "GTK frontend for encrypted vaults supporting gocryptfs and CryFS for encryption.";
> +    homepage = "https://mpobaschnig.github.io/vaults/";
> +    changelog = "https://github.com/mpobaschnig/vaults/releases/tag/${version}";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
Just `licenses.gpl3` is deprecated
