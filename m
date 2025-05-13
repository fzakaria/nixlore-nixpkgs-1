From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow: init at 3.0.0
Date: Tue, 13 May 2025 11:10:48 +0000
Message-ID: <406732.rc2086562263@nixpkgs.nixlore.dev>
In-Reply-To: <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
References: <406732@nixpkgs.nixlore.dev> <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406732#discussion_r2086562263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  inkscape,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arrow";
> +  version = "3.0.0";
> +  description = "Game Narrative Design Tool";

```suggestion
```

This should go inside `meta`.
