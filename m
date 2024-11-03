From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlauncher: init at 0.1.2
Date: Sun, 03 Nov 2024 10:27:22 +0000
Message-ID: <353162.rc1826949401@nixpkgs.nixlore.dev>
In-Reply-To: <353162.patch.bd112af16a93@nixpkgs.nixlore.dev>
References: <353162@nixpkgs.nixlore.dev> <353162.patch.bd112af16a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353162#discussion_r1826949401
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "GUI for launching applications, written in Rust";
> +    homepage = "https://github.com/hyprutils/hyprlauncher";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ arminius-smh ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "GUI for launching applications, written in Rust";
    homepage = "https://github.com/hyprutils/hyprlauncher";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ arminius-smh ];
    platforms = lib.platforms.linux;
```
