From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 18:25:49 +0000
Message-ID: <356826.rc1852653416@nixpkgs.nixlore.dev>
In-Reply-To: <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852653416
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        chmod +x $out/bin/${name}
> +      ''
> +    else
> +      ''
> +        mv ${path}/deb/*/data/usr $out
> +      '';
> +  meta = {
> +    description = "Neohtop is a system monitor, similar to htop but not a TUI";

Use upstream's descriptions as much as possible
```suggestion
    description = "Modern, cross-platform system monitor built on top of Svelte, Rust, and Tauri";
```
