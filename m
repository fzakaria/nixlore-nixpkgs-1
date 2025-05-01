From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: add darwin support
Date: Thu, 01 May 2025 18:24:56 +0000
Message-ID: <383835.rc2070623760@nixpkgs.nixlore.dev>
In-Reply-To: <383835.patch.2c14a3e73eb5@nixpkgs.nixlore.dev>
References: <383835@nixpkgs.nixlore.dev> <383835.patch.2c14a3e73eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383835#discussion_r2070623760
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-compass/linux.nix b/pkgs/by-name/mo/mongodb-compass/linux.nix
> @@ -0,0 +1,132 @@
> [...]
> +    xorg.libxkbfile
> +    xorg.libxshmfence
> +    (lib.getLib stdenv.cc.cc)
> +  ];
> +
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
  inherit pname version meta;
```
