From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:32:41 +0000
Message-ID: <360310.rc1875905467@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875905467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch b/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch
> @@ -0,0 +1,58 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index 0c0568a..f12d50e 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -105,15 +105,17 @@ macro(pyside_config option output_var)

```suggestion
@@ -105,15 +105,16 @@ macro(pyside_config option output_var)
```
