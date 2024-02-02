From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: update
Date: Fri, 02 Feb 2024 13:33:14 +0000
Message-ID: <284685.rc1476066550@nixpkgs.nixlore.dev>
In-Reply-To: <284685.patch.15dce9735a61@nixpkgs.nixlore.dev>
References: <284685@nixpkgs.nixlore.dev> <284685.patch.15dce9735a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284685#discussion_r1476066550
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
> @@ -1,21 +1,22 @@
>  { lib
>  , fetchFromGitHub
> +, fetchpatch2

is this still required?
