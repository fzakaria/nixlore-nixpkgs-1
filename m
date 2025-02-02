From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Sun, 02 Feb 2025 20:54:08 +0000
Message-ID: <378882.rc1938577590@nixpkgs.nixlore.dev>
In-Reply-To: <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev> <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#discussion_r1938577590
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  meta = with lib; {
> +    description = "View and edit graphs";
> +    homepage = "https://github.com/SeaDve/Delineate";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.nekowinston ];
> +    platforms = platforms.linux;
> +    mainProgram = "delineate";
> +  };

```suggestion
  meta = {
    description = "View and edit graphs";
    homepage = "https://github.com/SeaDve/Delineate";
    license = lib.licenses.gpl3Plus;
    maintainers = [ lib.maintainers.nekowinston ];
    platforms = lib.platforms.linux;
    mainProgram = "delineate";
  };
```
