From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 12 Mar 2025 22:12:39 +0000
Message-ID: <333545.rc1992367649@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1992367649
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
> @@ -6,11 +6,12 @@
>    lib,
>    pkgs,
>    newScope,
> -  apps,

Hi! At a glance, this change seems to make it impossible to override the json manifests out-of-tree (I was using this in my overlays). If that's correct, here's a hotfix: https://github.com/NixOS/nixpkgs/pull/389371
