From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: init at 0.2.0
Date: Wed, 13 Nov 2024 02:15:49 +0000
Message-ID: <354870.rc1839271968@nixpkgs.nixlore.dev>
In-Reply-To: <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
References: <354870@nixpkgs.nixlore.dev> <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354870#discussion_r1839271968
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeCheckInputs = [ git ];
> +
> +  meta = {
> +    description = "A syntax-aware git merge driver for a growing collection of programming languages and file formats";
> +    mainProgram = "mergiraf";
> +    homepage = "https://mergiraf.org/";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://codeberg.org/mergiraf/mergiraf/src/branch/main/Cargo.toml#L5

(`licenses.gpl3` is deprecated)
