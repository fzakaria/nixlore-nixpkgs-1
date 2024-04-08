From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Mon, 08 Apr 2024 19:58:25 +0000
Message-ID: <301553.rc1556372542@nixpkgs.nixlore.dev>
In-Reply-To: <301553@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1556372542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.2023_11_10.5ec3634";
> +  src = fetchgit {
> +    url = "git://passt.top/passt";
> +    rev = "5ec3634b07215337c2e69d88f9b1d74711897d7d";
> +    hash = "sha256-76CD9PYD/NcBkmRYFSZaYl381QJjuWo0VsNdh31d6/M=";
> +  };
> +  nativeBuildInputs = [ ];
> +  buildInputs = [];

```suggestion
```
