From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 12:34:46 +0000
Message-ID: <392354.rc2009102799@nixpkgs.nixlore.dev>
In-Reply-To: <392354.rc2009099802@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.rc2009099802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009102799
X-GitHub-Login: phaer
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

Why wouldn't we? You can still find them in git history if you need their contact details.
We also did so in the last few commits that dropped maintainers.

It's on me for leaving the checkmark there, but I'd still appreciate If you gave a short summary and rationale when force-pushing to branches i opened :)
