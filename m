From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Sat, 12 Oct 2024 01:30:42 +0000
Message-ID: <345404.c2408289974@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#issuecomment-2408289974
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be nicer to not include the version in the path. That way, if people need to write scripts or make links or anything without evaluating any Nix, those paths will be stable across updates.

I also wonder if there's a more standard path to use than `/app`? Maybe something traditionally in `/usr/local` (`libexec`?) or `/opt`?
