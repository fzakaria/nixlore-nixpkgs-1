From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: docker-systemctl-replacement at 1.5.7417
Date: Sun, 27 Oct 2024 14:54:59 +0000
Message-ID: <282702.rc1818118015@nixpkgs.nixlore.dev>
In-Reply-To: <282702.patch.585da2b37efe@nixpkgs.nixlore.dev>
References: <282702@nixpkgs.nixlore.dev> <282702.patch.585da2b37efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282702#discussion_r1818118015
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3310,6 +3310,8 @@ self: super: with self; {
>  
>    docker = callPackage ../development/python-modules/docker { };
>  
> +  docker-systemctl-replacement = callPackage ../development/python-modules/docker-systemctl-replacement { };

wrong path?
