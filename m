From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 08:54:48 +0000
Message-ID: <354119.rc1841804768@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.cdfe47023868@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.cdfe47023868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841804768
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/printing/printing.patch b/pkgs/development/compilers/dart/package-source-builders/printing/printing.patch
> @@ -3,15 +3,15 @@
>  @@ -16,6 +16,7 @@
>   set(PROJECT_NAME "printing")
>   project(${PROJECT_NAME} LANGUAGES CXX)
> - 
> -+set(PDFIUM_DIR $ENV{PDFIUM_DIR})

Doesn't setting `env.PDFIUM_DIR` / `cmakeFlags` work?
