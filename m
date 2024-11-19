From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pedro-raccoon-plymouth init 1.1
Date: Tue, 19 Nov 2024 08:33:43 +0000
Message-ID: <333794.rc1847893642@nixpkgs.nixlore.dev>
In-Reply-To: <333794.patch.da2e0256ec4a@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev> <333794.patch.da2e0256ec4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794#discussion_r1847893642
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix b/pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --replace-fail "/usr/" "$out/"
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Simple Pedro racoon meme Plymouth theme.";

```suggestion
    description = "Simple Pedro racoon meme Plymouth theme";
```
