From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-maker: init at 1.3
Date: Mon, 18 Nov 2024 15:07:16 +0000
Message-ID: <315483.rc1846750446@nixpkgs.nixlore.dev>
In-Reply-To: <315483.patch.a9763f63694d@nixpkgs.nixlore.dev>
References: <315483@nixpkgs.nixlore.dev> <315483.patch.a9763f63694d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315483#discussion_r1846750446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A procedural materials authoring tool";
> +    homepage = "https://www.materialmaker.org";
> +    license = lib.licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ lelgenio ];

```suggestion
    maintainers = with lib.maintainers; [ lelgenio ];
    mainProgram = "material-maker";
```
