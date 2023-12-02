From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: deprecate `libelf` package in favor of `elfutils`
Date: Sat, 02 Dec 2023 01:58:09 +0000
Message-ID: <271568.rc1412700261@nixpkgs.nixlore.dev>
In-Reply-To: <271568.patch.b8a50a81d5c1@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev> <271568.patch.b8a50a81d5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568#discussion_r1412700261
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elf-dissector/default.nix b/pkgs/applications/misc/elf-dissector/default.nix
> @@ -2,23 +2,23 @@
> [...]
> -  version = "unstable-2023-06-06";
> +  version = "unstable-2023-11-25";
>  
>    src = fetchgit {
>      url = "https://invent.kde.org/sdk/elf-dissector.git";
> -    rev = "de2e80438176b4b513150805238f3333f660718c";
> -    hash = "sha256-2yHPVPu6cncXhFCJvrSodcRFVAxj4vn+e99WhtiZniM=";
> +    rev = "888ef6581df0400db45e0a7829a7336531b12641";

upstream made fixes to enable this.
