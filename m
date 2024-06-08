From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novelwriter: init at 2.4.3
Date: Sat, 08 Jun 2024 23:10:11 +0000
Message-ID: <318213.rc1632128807@nixpkgs.nixlore.dev>
In-Reply-To: <318213.patch.6e89e36e2674@nixpkgs.nixlore.dev>
References: <318213@nixpkgs.nixlore.dev> <318213.patch.6e89e36e2674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318213#discussion_r1632128807
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    description = "Open source plain text editor designed for writing novels";
> +    homepage = "https://novelwriter.io";
> +    changelog = "https://github.com/vkbo/novelWriter/blob/main/CHANGELOG.md";
> +    license = with lib.licenses; [ gpl3 ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    mainProgram = "novelwriter";
> +
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;

```suggestion
    platforms = with lib.platforms; unix ++ windows;
```
