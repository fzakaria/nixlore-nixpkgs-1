From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 07 Jan 2025 17:46:25 +0000
Message-ID: <367971.rc1905841961@nixpkgs.nixlore.dev>
In-Reply-To: <367971.patch.b3a9b074bd7d@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev> <367971.patch.b3a9b074bd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#discussion_r1905841961
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    license = lib.licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      scd31
> +    ];
> +    mainProgram = "wsjtz";
> +  };
> +})

```suggestion
  meta = {
    description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
    homepage = "https://sourceforge.net/projects/wsjt-z/";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      scd31
    ];
    mainProgram = "wsjtz";
  };
})
```
The `with lib;` pattern is discouraged.
