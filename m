From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] venera: init at 1.0.8
Date: Tue, 03 Dec 2024 16:45:02 +0000
Message-ID: <359919.rc1868067765@nixpkgs.nixlore.dev>
In-Reply-To: <359919.patch.946dbfcfa44e@nixpkgs.nixlore.dev>
References: <359919@nixpkgs.nixlore.dev> <359919.patch.946dbfcfa44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359919#discussion_r1868067765
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/CMakeLists.txt b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/CMakeLists.txt
> @@ -0,0 +1,26 @@
> [...]
> +pkg_check_modules(SQLITE REQUIRED sqlite3)
> +
> +add_library(${PLUGIN_NAME} SHARED
> +  "sqlite3_flutter_libs_plugin.cc"
> +)
> +
> +# Not applying the standard settings because we compile sqlite3
> +# which fails with -Wall -Werror. But we apply most of them:

```suggestion
```
