From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delfin: init at 0.3.0
Date: Tue, 16 Jan 2024 01:26:16 +0000
Message-ID: <275607.rc1452839025@nixpkgs.nixlore.dev>
In-Reply-To: <275607.patch.d8c12720e33c@nixpkgs.nixlore.dev>
References: <275607@nixpkgs.nixlore.dev> <275607.patch.d8c12720e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275607#discussion_r1452839025
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    libglvnd
> +    libepoxy
> +    mpv
> +    openssl
> +  ];
> +
> +  mesonFlags = [
> +    "-Dprofile=release"

```suggestion
    (lib.mesonOption "profile" "release")
```
