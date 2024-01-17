From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Wed, 17 Jan 2024 20:12:00 +0000
Message-ID: <281588.rc1456423322@nixpkgs.nixlore.dev>
In-Reply-To: <281588.patch.42c35890f1d5@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.patch.42c35890f1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1456423322
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15378,6 +15378,12 @@
> [...]
>      githubId = 5376043;
>    };
> +  rafaelsgirao = {
> +    email = "git-nixpkgs@rafael.ovh";
> +    github = "rafaelsgirao";
> +    githubId = 7544832;
> +    name = "Rafael Girão";
> +  };

The commit adding you as a maintainer should come before the package commit (:
