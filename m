From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Thu, 17 Oct 2024 11:03:28 +0000
Message-ID: <348417.rc1804564322@nixpkgs.nixlore.dev>
In-Reply-To: <348417.rc1802078457@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.rc1802078457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1804564322
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3804,6 +3804,13 @@
>      githubId = 98980;
>      name = "Chmouel Boudjnah";
>    };
> +  chn = {

Also, following the [versioning guide](https://github.com/NixOS/nixpkgs/blob/0a0c9e56cd7cfe1b18745fd5c6c741a3d1b6a0ca/pkgs/README.md#versioning), I think the package version and commit title should be changed from `0.0.18` to `"0.0.18-unstable-2024-09-22"` (and also remove `with patches in master` from the commit title)
