From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Tue, 22 Apr 2025 19:38:16 +0000
Message-ID: <398813.rc2054741416@nixpkgs.nixlore.dev>
In-Reply-To: <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2054741416
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [
    openssl
    rust-jemalloc-sys
    sqlite
  ];
```
