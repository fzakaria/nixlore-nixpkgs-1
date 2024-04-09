From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Tue, 09 Apr 2024 08:09:27 +0000
Message-ID: <290496.rc1557173219@nixpkgs.nixlore.dev>
In-Reply-To: <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1557173219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ophcrack";
> +  version = "3.8.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/ophcrack/files/ophcrack/3.8.0/ophcrack-3.8.0.tar.bz2";

```suggestion
    url = "mirror://sourceforge/project/ophcrack/ophcrack/3.8.0/ophcrack-3.8.0.tar.bz2";
```

Didn't test
