From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 04 Mar 2024 21:41:24 +0000
Message-ID: <289664.rc1511834884@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1511834884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    description = "The UI for GitButler.";
> +    homepage = "https://gitbutler.com";
> +    downloadPage = homepage;
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
> +    license = lib.licenses.fsl-10-mit;
> +    maintainers = with lib.maintainers; [ hacker1024 ];
> +    platforms = with lib.platforms; all;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```
That doesn't need to be set
