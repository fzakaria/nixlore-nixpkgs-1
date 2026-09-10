From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 10 Sep 2026 21:39:56 +0000
Message-ID: <353890.rc3983737813@nixpkgs.nixlore.dev>
In-Reply-To: <353890.rc2837336125@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.rc2837336125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r3983737813
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +        createHome = true;
> +      };
> +
> +      users.groups.seaweedfs = { };
> +
> +      systemd.tmpfiles = {
> +        settings = {
> +          "seaweedfs-base" = {

Hi,

Thank for review im go to check that.

Best Regards
