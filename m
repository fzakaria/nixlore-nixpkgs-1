From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Mon, 21 Oct 2024 12:35:14 +0000
Message-ID: <349656.rc1808711526@nixpkgs.nixlore.dev>
In-Reply-To: <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev> <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656#discussion_r1808711526
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "https://github.com/Nokse22/inspector";
> +    description = "A Gtk4 Libadwaita wrapper for various system info cli commands";
> +    license = lib.licenses.gpl3Plus;

Looks like the project has 2 licenses
https://github.com/Nokse22/inspector/blob/745e61b1720f600ebe0d21dc330eb3067ac97b5b/data/io.github.nokse22.inspector.appdata.xml.in#L4

```suggestion
    license = with lib.licenses; [
      gpl3Plus
      cc0
    ];
```
