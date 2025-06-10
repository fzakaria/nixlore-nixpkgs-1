From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 16:03:23 +0000
Message-ID: <415209.rc2138285228@nixpkgs.nixlore.dev>
In-Reply-To: <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2138285228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "xenia-canary";
> +      desktopName = "Xenia Canary";
> +      genericName = "Xbox 360 Emulator";
> +      exec = "xenia_canary";
> +      comment = "Xbox 360 Emulator Research Project";
> +      icon = "xenia-canary";

```suggestion
      icon = "xenia-canary";
      startupWMClass = "Xenia_canary";
```

These two are found by running `xprop WM_CLASS` and clicking the window.
