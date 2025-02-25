From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: use Xapian over SearchXapian
Date: Tue, 25 Feb 2025 10:20:40 +0000
Message-ID: <384817.rc1969475906@nixpkgs.nixlore.dev>
In-Reply-To: <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev> <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817#discussion_r1969475906
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -22483,21 +22483,6 @@ with self; {
>      };
>    };
>  
> -  SearchXapian = buildPerlPackage {

`SearchXapian` is indeed marked as "Old stable release" on https://xapian.org/download, so indeed I guess it deserves to be removed.
