From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Fri, 21 Mar 2025 20:40:03 +0000
Message-ID: <391924.rc2008304422@nixpkgs.nixlore.dev>
In-Reply-To: <391924.patch.201020854719@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev> <391924.patch.201020854719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#discussion_r2008304422
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  checkFlags = [
> +    "-skip=^TestLookup$" # requires internet
> +  ];
> +
> +  meta = {
> +    description = "Weighs the soul of incoming HTTP requests using proof-of-work to stop AI crawlers";
> +    homepage = "https://github.com/TecharoHQ/anubis/";
> +    changelog = "https://github.com/TecharoHQ/anubis/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/TecharoHQ/anubis/releases/tag/v${finalAttrs.version}";
```

looks like they removed the changelog file
