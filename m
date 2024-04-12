From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix various metadata urls
Date: Fri, 12 Apr 2024 22:04:46 +0000
Message-ID: <299293.rc1563267507@nixpkgs.nixlore.dev>
In-Reply-To: <299293.patch.915b968b3369@nixpkgs.nixlore.dev>
References: <299293@nixpkgs.nixlore.dev> <299293.patch.915b968b3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299293#discussion_r1563267507
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bam/default.nix b/pkgs/development/tools/build-managers/bam/default.nix
> @@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
>      ];
>      platforms = platforms.linux;
>      license = licenses.zlib;
> -    downloadPage = "http://matricks.github.com/bam/";
> +    downloadPage = "http://matricks.github.io/bam/";

https?
