From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zim-tools: 3.4.0 -> 3.5.0, fix build with icu76; zimlib: remove
Date: Sat, 08 Mar 2025 02:52:52 +0000
Message-ID: <387922.rc1985951452@nixpkgs.nixlore.dev>
In-Reply-To: <387922.rc1985946115@nixpkgs.nixlore.dev>
References: <387922@nixpkgs.nixlore.dev> <387922.rc1985946115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387922#discussion_r1985951452
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zim-tools/package.nix b/pkgs/by-name/zi/zim-tools/package.nix
> @@ -2,40 +2,51 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

Oh, yes, I'm dumb
