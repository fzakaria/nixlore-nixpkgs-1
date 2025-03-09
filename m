From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: unbreak cross compilation
Date: Sun, 09 Mar 2025 08:26:16 +0000
Message-ID: <388297.rc1986250427@nixpkgs.nixlore.dev>
In-Reply-To: <388297.patch.1c1aba79872d@nixpkgs.nixlore.dev>
References: <388297@nixpkgs.nixlore.dev> <388297.patch.1c1aba79872d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388297#discussion_r1986250427
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
> @@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    doCheck = true;
> +  patches = [ ./build_doc_deps_by_default.patch ];

```suggestion
  # https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/issues/124
  patches = [ ./build_doc_deps_by_default.patch ];
```
