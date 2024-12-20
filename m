From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Fri, 20 Dec 2024 19:27:06 +0000
Message-ID: <344580.rc1894312283@nixpkgs.nixlore.dev>
In-Reply-To: <344580.patch.5e1e938d40e8@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev> <344580.patch.5e1e938d40e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#discussion_r1894312283
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
> @@ -0,0 +1,25 @@
> [...]
> +---
> + src/plasmastyle.cpp | 2 +-
> + 1 file changed, 1 insertion(+), 1 deletion(-)
> +
> +diff --git a/src/plasmastyle.cpp b/src/plasmastyle.cpp
> +index a266150..c86fd20 100644
> +--- a/src/plasmastyle.cpp
> ++++ b/src/plasmastyle.cpp

```suggestion
--- a/src/plugins/plasmastyle.cpp
+++ b/src/plugins/plasmastyle.cpp
```
Otherwise it doesn't find the right file.
