From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 16:25:49 +0000
Message-ID: <367113.rc1895927236@nixpkgs.nixlore.dev>
In-Reply-To: <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895927236
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  buildInputs = [
> +    aquamarine
> +    cairo
> +    hyprcursor
> +    hyprgraphics
> +    hyprlang
> +    hyprutils
> +    libinput

```suggestion
    libgbm
    libinput
```

Do you just need to add this?
