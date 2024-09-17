From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add prompt scripts and share helper
Date: Tue, 17 Sep 2024 17:49:10 +0000
Message-ID: <342032.rc1763649107@nixpkgs.nixlore.dev>
In-Reply-To: <342032.rc1761045037@nixpkgs.nixlore.dev>
References: <342032@nixpkgs.nixlore.dev> <342032.rc1761045037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342032#discussion_r1763649107
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstatus/default.nix b/pkgs/applications/version-management/gitstatus/default.nix
> @@ -11,7 +18,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-b+9bwJ87VV6rbOPobkwMkDXGH34STjYPlt8wCRR5tEc=";
>    };
>  
> -  buildInputs = [ (callPackage ./romkatv_libgit2.nix { }) ];
> +  buildInputs = [(callPackage ./romkatv_libgit2.nix {})];

Reformatted with nixfmt
