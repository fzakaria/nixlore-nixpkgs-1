From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-activewindow: init at 1.0.1
Date: Sat, 20 Apr 2024 15:22:27 +0000
Message-ID: <305404.rc1573316690@nixpkgs.nixlore.dev>
In-Reply-To: <305404.patch.72c2b8bc87bb@nixpkgs.nixlore.dev>
References: <305404@nixpkgs.nixlore.dev> <305404.patch.72c2b8bc87bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305404#discussion_r1573316690
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-activewindow/package.nix b/pkgs/by-name/hy/hyprland-activewindow/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-8pzm8uIyvlz4nHbxtmbMblFIj38M2VsenaKzJ9di1Do=";
> +  };
> +
> +  cargoHash = "sha256-wIF0qa1dyZlcsLPL2TflFQFPm4Pe9TWHe1F2L1YccZ8=";
> +
> +  meta = with lib; {
> +    description = "A multi-monitor-aware Hyprland workspace widget helper.";
> +    homepage = "https://github.com/FieldOfClay/hyprland-workspaces";

```suggestion
    homepage = "https://github.com/FieldofClay/hyprland-activewindow";
```
