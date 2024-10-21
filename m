From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Mon, 21 Oct 2024 12:47:29 +0000
Message-ID: <349656.rc1808732372@nixpkgs.nixlore.dev>
In-Reply-To: <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev> <349656.patch.b01da391b7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656#discussion_r1808732372
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pciutils
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "https://github.com/Nokse22/inspector";
> +    description = "A Gtk4 Libadwaita wrapper for various system info cli commands";

Almost forgot about this 😅
```suggestion
    description = "Gtk4 Libadwaita wrapper for various system info cli commands";
```
