From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 12 Aug 2025 23:28:28 +0000
Message-ID: <405918.rc2271576515@nixpkgs.nixlore.dev>
In-Reply-To: <405918.patch.82878a868896@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev> <405918.patch.82878a868896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#discussion_r2271576515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendsviewer-next/frontend.nix b/pkgs/by-name/le/legendsviewer-next/frontend.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  inherit version src patches;
> +
> +  nodejs = nodejs_22;
> +  npmDepsHash = "sha256-pnhjGlss8U18fK4VKCPiM9kKhmUaJMMBcDOqA/Bexj4=";
> +
> +  postPatch = ''
> +    cd "./LegendsViewer.Frontend/${pname}"

```suggestion
    cd ./LegendsViewer.Frontend/legends-viewer-frontend
```
using pname like this is an anti pattern
