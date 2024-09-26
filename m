From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Thu, 26 Sep 2024 05:40:11 +0000
Message-ID: <344580.rc1776412662@nixpkgs.nixlore.dev>
In-Reply-To: <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev> <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#discussion_r1776412662
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch b/pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch
> @@ -0,0 +1,34 @@
> [...]
> +--- a/src/icons.cpp
> ++++ b/src/icons.cpp
> +@@ -9,16 +9,7 @@ void Icons::setIcons(QString iconTheme)
> + {
> +     iconProcess = new QProcess;
> +
> +-    // locate plasma-changeicons program
> +-    QString locateProgram = "whereis";

This is ... wow.
