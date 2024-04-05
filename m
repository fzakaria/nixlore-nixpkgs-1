From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bstone: init at 1.2.12
Date: Fri, 05 Apr 2024 16:59:38 +0000
Message-ID: <301881.rc1554006480@nixpkgs.nixlore.dev>
In-Reply-To: <301881.patch.bb24ed2abe66@nixpkgs.nixlore.dev>
References: <301881@nixpkgs.nixlore.dev> <301881.patch.bb24ed2abe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301881#discussion_r1554006480
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = with licenses; [
> +      gpl2Plus # Original game source code
> +      mit # BStone
> +    ];
> +    maintainers = with maintainers; [ keenanweaver ];
> +    mainProgram = "bstone";
> +    platforms = platforms.linux; #TODO: macOS / Darwin support

```suggestion
    platforms = lib.platforms.linux; #TODO: macOS / Darwin support
```
