From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell.nix: remove nixpkgs-review
Date: Fri, 17 Jan 2025 08:08:24 +0000
Message-ID: <373945.c2597656920@nixpkgs.nixlore.dev>
In-Reply-To: <373945@nixpkgs.nixlore.dev>
References: <373945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373945#issuecomment-2597656920
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but the pinned version in `shell.nix` is 2.12.0.
> 
> In that case, why don't we just update the version pin? From what I can tell, we only pin the version to avoid rebuilds of the shell during development.

either way -- remove it or make it work. the current situation is not great. if no one is going to be maintaining it to keep it up to date it should be removed.
