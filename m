From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/languages-frameworks/python: Reword section to make commit rules a bit clearer
Date: Thu, 05 Sep 2024 01:19:22 +0000
Message-ID: <339643.rc1744683136@nixpkgs.nixlore.dev>
In-Reply-To: <339643.rc1744626459@nixpkgs.nixlore.dev>
References: <339643@nixpkgs.nixlore.dev> <339643.rc1744626459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339643#discussion_r1744683136
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2017,10 +2017,12 @@ The following rules are desired to be respected:
> [...]
> -  It is highly recommended to specify the current default version to enable
> -  automatic build by ofborg.
> +* Commit names of Python libraries must reflect that they are Python
> +  libraries (e.g. `python311Packages.numpy: 1.11 -> 1.12`).
> +* The current default version of python should be included
> +  in commit messages to enable automatic builds by ofborg.
> +  For example `python311Packages.numpy: 1.11 -> 1.12` should be used rather
> +  than `python3Packages.numpy: 1.11 -> 1.12`.

I have been checking python libraries for over a year and have never had it work. Maybe they missed that someone ran it manually.
People don't read much documentation, but they often ask reviewers to show them documentation.
It needs to be clearly stated to avoid unnecessary discussion.
