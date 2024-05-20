From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-kbptr: init at 0.2.1
Date: Mon, 20 May 2024 20:18:52 +0000
Message-ID: <312910.rc1607234606@nixpkgs.nixlore.dev>
In-Reply-To: <312910.patch.65379b1c1fa1@nixpkgs.nixlore.dev>
References: <312910@nixpkgs.nixlore.dev> <312910.patch.65379b1c1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312910#discussion_r1607234606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  passthru = {
> +    updateScript = gitUpdater { };
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/moverest/wl-kbptr";
> +    description = "Control the mouse pointer with the keyboard on Wayland.";

```suggestion
    description = "Control the mouse pointer with the keyboard on Wayland";
```
