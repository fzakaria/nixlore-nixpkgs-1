From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: init at 0.4.1
Date: Sat, 21 Jun 2025 04:36:54 +0000
Message-ID: <413001.rc2159862009@nixpkgs.nixlore.dev>
In-Reply-To: <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
References: <413001@nixpkgs.nixlore.dev> <413001.patch.aace24d3f69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413001#discussion_r2159862009
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/TBB-version.patch b/pkgs/by-name/to/todds/TBB-version.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -60,7 +60,7 @@ if (TODDS_REGULAR_EXPRESSIONS)
> + endif ()
> + find_package(OpenCV 4.0 REQUIRED)
> + find_package(Threads REQUIRED)
> +-find_package(TBB 2021.5.0 REQUIRED)
> ++find_package(TBB 2021.11.0 REQUIRED)

Just patch out the version requirement?
