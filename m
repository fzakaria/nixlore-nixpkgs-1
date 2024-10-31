From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Thu, 31 Oct 2024 12:33:22 +0000
Message-ID: <344225.rc1824371039@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1824371039
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  makeDesktopItem,
> +  makeWrapper,
> +  stdenv,
> +  temurin-jre-bin-17,

add fetchTarball here to solve the problem.
