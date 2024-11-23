From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 02:21:12 +0000
Message-ID: <358085.rc1855012790@nixpkgs.nixlore.dev>
In-Reply-To: <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.patch.7235e9075d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1855012790
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/draco.patch b/pkgs/applications/misc/blender/draco.patch
> @@ -1,26 +1,33 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index 97596dbee8d..d1ad6ac5de0 100644

It’s fine to have this only work on 4.3, we don’t currently support building on different versions anyway (maybe one day will do LTS as well…)
