From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-twister: init at 1.0.0
Date: Wed, 14 May 2025 14:48:54 +0000
Message-ID: <403332.rc2089134682@nixpkgs.nixlore.dev>
In-Reply-To: <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev> <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332#discussion_r2089134682
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://git.taler.net/twister.git";
> +    description = "Fault injector for HTTP traffic";
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = with lib.maintainers; [ ];
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "twister";

```suggestion
    mainProgram = "twister";
    platforms = lib.platforms.linux;
```
