From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sat, 05 Jul 2025 21:31:21 +0000
Message-ID: <406638.rc2187758440@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187758440
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/0001-makefile-efi-output-directory.patch b/pkgs/by-name/xe/xen/0001-makefile-efi-output-directory.patch
> @@ -0,0 +1,42 @@
> +From 76a9d34fa3b789697219d8e78383a19c4105cb20 Mon Sep 17 00:00:00 2001
> +From: Fernando Rodrigues <alpha@sigmasquadron.net>
> +Date: Fri, 4 Jul 2025 18:07:01 +0000
> +Subject: [PATCH 1/2] xen/Makefile: patch .efi output directory
> +
> +This is necessary so the build doesn not fail when Xen tries to install

```suggestion
This is necessary so the build does not fail when Xen tries to install
```
