From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-blahaj-theme: init at 1.0.0
Date: Tue, 12 Nov 2024 10:36:11 +0000
Message-ID: <348061.rc1837870166@nixpkgs.nixlore.dev>
In-Reply-To: <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev> <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061#discussion_r1837870166
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    shopt -s extglob
> +
> +    # deal with all the non ascii stuff
> +    mv !(*([[:graph:]])) blahaj
> +    mv blahaj blahaj.plymouth

```suggestion
    mv !(*([[:graph:]])) blahaj.plymouth
```
