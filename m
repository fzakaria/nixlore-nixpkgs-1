From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 19:14:30 +0000
Message-ID: <425530.rc2208449871@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.394922a132d3@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.394922a132d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208449871
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libX11
> +    libXi
> +    libXrandr
> +    libXinerama
> +    libXcursor
> +    libGL
> +    libXxf86vm
> +    libxcrypt # Add this to buildInputs

```suggestion
    libxcrypt
```
