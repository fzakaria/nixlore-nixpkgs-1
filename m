From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Tue, 09 Jan 2024 19:29:10 +0000
Message-ID: <279472.rc1446512607@nixpkgs.nixlore.dev>
In-Reply-To: <279472.rc1446462043@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.rc1446462043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1446512607
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16346,12 +16346,6 @@
> [...]
>      }];
>    };
> -  samuelrivas = {
> -    email = "samuelrivas@gmail.com";
> -    github = "samuelrivas";
> -    githubId = 107703;
> -    name = "Samuel Rivas";
> -  };

The most recent commit was two weeks ago. I have written this patch before that.
And the latest change of code before that was two years ago.
And the latest change before that was three years ago.
And before that, four years.
And before that, eight years.

At best they is not a regular contributor. Keep them to maintainers makes few sense, since we don't require maintainership to make sporadic contributions.
