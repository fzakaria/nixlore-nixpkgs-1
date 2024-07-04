From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Thu, 04 Jul 2024 06:59:46 +0000
Message-ID: <324471.rc1665225204@nixpkgs.nixlore.dev>
In-Reply-To: <324471.patch.91069620eaaa@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.patch.91069620eaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1665225204
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch
> @@ -183,7 +203,7 @@ diff -ur a/dist/aclocal/sequence.m4 b/dist/aclocal/sequence.m4
>   			$db_cv_seq_type l;
>   			unsigned $db_cv_seq_type u;
>  @@ -59,7 +62,9 @@
> -				return (1);

What is this thing?
