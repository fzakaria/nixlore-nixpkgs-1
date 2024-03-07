From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Thu, 07 Mar 2024 08:59:37 +0000
Message-ID: <293722.rc1515785601@nixpkgs.nixlore.dev>
In-Reply-To: <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1515785601
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
> +
> +  meta = {
> +    description = "A useful clipboard manager TUI for Unix";
> +    homepage = "https://github.com/savedra1/clipse";
> +    license = lib.licenses.mit;
> +    mainProgram = "clipse";
> +    maintainers = [ savedra1 ];

```suggestion
    maintainers = [ lib.maintainers.savedra1 ];
```
