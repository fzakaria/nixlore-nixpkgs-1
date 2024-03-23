From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: re-fetch upon version changes
Date: Sat, 23 Mar 2024 15:53:24 +0000
Message-ID: <294068.c2016531283@nixpkgs.nixlore.dev>
In-Reply-To: <294068@nixpkgs.nixlore.dev>
References: <294068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294068#issuecomment-2016531283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the concern we have now was the same concern from [7 years ago](https://github.com/NixOS/nixpkgs/commit/c3255fe8ec32#commitcomment-25289921) :upside_down_face:

> At least for me descriptive names in /nix/store are important (for example if I want to look at the sources of a package that I've recently built I just `ls -d /nix/store/*name*`), and independence of the hash from the fetch method is not

And now every nix user gets to trip on FOD moments, so badly that we have to warn them in the manual about it.

Anyway maybe the new RFC will help sort it.
