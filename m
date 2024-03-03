From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahaj: enable mt by default and add static
Date: Sun, 03 Mar 2024 11:25:38 +0000
Message-ID: <270608.rc1510243432@nixpkgs.nixlore.dev>
In-Reply-To: <270608.rc1507484894@nixpkgs.nixlore.dev>
References: <270608@nixpkgs.nixlore.dev> <270608.rc1507484894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270608#discussion_r1510243432
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blahaj/default.nix b/pkgs/tools/misc/blahaj/default.nix
> @@ -1,6 +1,9 @@
>  { lib
> +, stdenv
>  , crystal
>  , fetchFromGitHub
> +, mt ? true

This is run time multithreading as per https://crystal-lang.org/2019/09/06/parallelism-in-crystal/
