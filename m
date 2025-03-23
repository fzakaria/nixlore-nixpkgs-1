From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 13:39:56 +0000
Message-ID: <392354.rc2009119805@nixpkgs.nixlore.dev>
In-Reply-To: <392354.rc2009099802@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.rc2009099802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009119805
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4869,12 +4869,6 @@
> [...]
>      name = "B YI";
>    };
> -  copumpkin = {
> -    email = "pumpkingod@gmail.com";
> -    github = "copumpkin";
> -    githubId = 2623;
> -    name = "Dan Peebles";
> -  };

We do not keep maintainer list entries for people without maintained packages.
