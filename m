From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexpatch: init at 1.9.4
Date: Tue, 31 Dec 2024 11:55:30 +0000
Message-ID: <369642.rc1900076907@nixpkgs.nixlore.dev>
In-Reply-To: <369642.patch.65c8af3bb299@nixpkgs.nixlore.dev>
References: <369642@nixpkgs.nixlore.dev> <369642.patch.65c8af3bb299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369642#discussion_r1900076907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    ln -s $out/bin/hex-patch $out/bin/hexpatch
> +  '';
> +
> +  meta = {
> +    description = "Binary patcher and editor written in Rust with a terminal user interface.";

```suggestion
    description = "Binary patcher and editor written in Rust with a terminal user interface";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
