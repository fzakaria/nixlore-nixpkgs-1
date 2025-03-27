From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 14:12:40 +0000
Message-ID: <393744.rc2016767529@nixpkgs.nixlore.dev>
In-Reply-To: <393744.patch.3ac09bba3d7d@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.patch.3ac09bba3d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2016767529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakectl/package.nix b/pkgs/by-name/la/lakectl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command line tool for LakeFS";
> +    homepage = "https://docs.lakefs.io/reference/cli.html";
> +    changelog = "https://github.com/treeverse/lakeFS/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ daspk04 ];

```suggestion
    maintainers = with lib.maintainers; [ daspk04 ];
    mainProgram = "lakectl";
```
