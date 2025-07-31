From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr-dashboard: init at 0.3.5
Date: Thu, 31 Jul 2025 06:40:26 +0000
Message-ID: <384514.rc2244486354@nixpkgs.nixlore.dev>
In-Reply-To: <384514.patch.f514ce3fb5e2@nixpkgs.nixlore.dev>
References: <384514@nixpkgs.nixlore.dev> <384514.patch.f514ce3fb5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384514#discussion_r2244486354
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr-dashboard/package.nix b/pkgs/by-name/wa/wayvr-dashboard/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    install -Dm644 wayvr-dashboard.svg $out/share/icons/hicolor/scalable/apps/wayvr-dashboard.svg
> +  '';
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = cargoRoot;
> +
> +  meta = {
> +    description = "A work-in-progress overlay application for launching various applications and games directly into a VR desktop environment";

```suggestion
    description = "Work-in-progress overlay application for launching various applications and games directly into a VR desktop environment";
```
