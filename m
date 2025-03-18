From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-idle: init at 0-unstable-2024-03-11
Date: Tue, 18 Mar 2025 16:58:18 +0000
Message-ID: <390851.rc2001523780@nixpkgs.nixlore.dev>
In-Reply-To: <390851.patch.b01c98086cf9@nixpkgs.nixlore.dev>
References: <390851@nixpkgs.nixlore.dev> <390851.patch.b01c98086cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390851#discussion_r2001523780
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-idle/package.nix b/pkgs/by-name/wl/wl-idle/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-d5OviYSAW9HFsWzO2Z+XRXsrfOhCdZLwArQrXWiypNI=";
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
> +
> +  meta = {
> +    description = "The simplest idle daemon for wayland";

```suggestion
    description = "Simple idle daemon for wayland using the ext_idle_notify_v1 protocol";
```
