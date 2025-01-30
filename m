From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: init at 0.2.0
Date: Thu, 30 Jan 2025 01:25:03 +0000
Message-ID: <377289.rc1934888905@nixpkgs.nixlore.dev>
In-Reply-To: <377289.patch.d794ff4d953e@nixpkgs.nixlore.dev>
References: <377289@nixpkgs.nixlore.dev> <377289.patch.d794ff4d953e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377289#discussion_r1934888905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isd/package.nix b/pkgs/by-name/is/isd/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    longDescription = ''
> +      isd (interactive systemd) is a TUI offering fuzzy search for systemd
> +      units, auto-refreshing previews, smart `sudo` handling, and a fully
> +      customizable interface for power-users and newcomers alike.
> +    '';
> +    homepage = "https://github.com/isd-project/isd";
> +    changelog = "https://github.com/isd-project/isd/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
```
