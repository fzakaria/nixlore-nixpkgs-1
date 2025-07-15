From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 19:10:45 +0000
Message-ID: <425530.rc2208443803@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208443803
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715191045.rydjahf5-56oaFzuixJR8DyrL_Nk0LHp7nHJxzMd_3E@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libXinerama,
> +  libXcursor,
> +  libGL,
> +  libXxf86vm,
> +  pkg-config,
> +  libxcrypt, # Add this

```suggestion
  libxcrypt,
```
