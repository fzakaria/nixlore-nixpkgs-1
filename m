From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add credentials file option
Date: Sun, 02 Feb 2025 05:24:58 +0000
Message-ID: <356919.c2629249929@nixpkgs.nixlore.dev>
In-Reply-To: <356919@nixpkgs.nixlore.dev>
References: <356919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356919#issuecomment-2629249929
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > please test with a local repository as input instead of pushing here each time.
> > 
> > alternatively anyone know how to unsubscribe from commits but not discussion?
> 
> Sorry about that, I know the pain I'm sub-ed to a few big PRs too aha
> I'll try to figure out how I can test locally (I just like doing it via GitHub because I can easily apply the patch instead of maintaining a second branch for 24.11 to rebase the changes onto and then use locally)

no need to maintain a 2nd branch, simply blacklist the module as is from your nixpkgs input and then input the module from the branch your working on.
probably not amazing practice to do this over stable and master but in my experience unstable to master has been fine.
