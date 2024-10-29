From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthlyls: init at 0.5.3
Date: Tue, 29 Oct 2024 17:44:41 +0000
Message-ID: <344270.rc1821296495@nixpkgs.nixlore.dev>
In-Reply-To: <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
References: <344270@nixpkgs.nixlore.dev> <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344270#discussion_r1821296495
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthlyls/package.nix b/pkgs/by-name/ea/earthlyls/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Earthly language server";
> +    homepage = "https://github.com/glehmann/earthlyls";
> +    changelog = "https://github.com/glehmann/earthlyls/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "earthlyls";
> +    maintainers = with lib.maintainers; [ paveloom ];
> +    platforms = lib.platforms.unix ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
Or did you intend linux ++ darwin?
