From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] river-filtile: init at 1.2.1
Date: Sun, 25 Feb 2024 22:04:08 +0000
Message-ID: <291392.rc1501906542@nixpkgs.nixlore.dev>
In-Reply-To: <291392.patch.647adf75d035@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev> <291392.patch.647adf75d035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392#discussion_r1501906542
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15173,6 +15173,13 @@
>      githubId = 4056630;
>      name = "Patrick Steinhardt";
>    };
> +  pkulak = {

This looks to be in order, however:
You need to create a separate commit for adding yourself as a maintainer. So if this pr is reverted your maintainership status is not.

Create a commit containing the maintainer-list.nix file changes BEFORE the package one titled 
`maintainers: add pkulak`
