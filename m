From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cproxy: init at 4.2.2
Date: Fri, 07 Mar 2025 11:56:13 +0000
Message-ID: <384784.rc1984938875@nixpkgs.nixlore.dev>
In-Reply-To: <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
References: <384784@nixpkgs.nixlore.dev> <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384784#discussion_r1984938875
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cproxy/package.nix b/pkgs/by-name/cp/cproxy/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Easy per application transparent proxy built on cgroup";
> +    homepage = "https://github.com/NOBLES5E/cproxy";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ oluceps ];
> +    mainProgram = "cproxy";

```suggestion
    mainProgram = "cproxy";
    platforms = lib.platforms.linux;
```
