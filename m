From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 13:37:24 +0000
Message-ID: <278907.rc1442896892@nixpkgs.nixlore.dev>
In-Reply-To: <278907.r1805976914@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.r1805976914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442896892
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, fetchurl }:
> +
> +let
> +  libPath = lib.makeLibraryPath [ stdenv.cc.cc  ];

Looks like you haven't run a formatter.
```suggestion
  libPath = lib.makeLibraryPath [ stdenv.cc.cc ];
```

Moreover, where is this variable even used?
