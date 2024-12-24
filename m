From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Tue, 24 Dec 2024 07:46:33 +0000
Message-ID: <316266.rc1896503672@nixpkgs.nixlore.dev>
In-Reply-To: <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.patch.e05745ad5fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1896503672
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  cmake,
> +  ninja,
> +  zlib,
> +  openssl,
> +  curl,
> +  glew,
> +  geos,
> +  boost185,

```suggestion
  boost,
```
boost 1.85 was removed some time ago. New default version is 1.86 so it should work. Also replace below.
