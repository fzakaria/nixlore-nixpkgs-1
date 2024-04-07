From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sun, 07 Apr 2024 16:04:38 +0000
Message-ID: <302057.rc1555002687@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1555002687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ]);
> +in
> +stdenv.mkDerivation rec {
> +  pname = "pwndbg";
> +  version = lib.getVersion pwndbg-py;
> +  format = "other";
> +
> +  src = pwndbg-py.src;

```suggestion
  inherit (pwndbg-py) src;
```
