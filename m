From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] fdroidserver: Add libvirt
Date: Mon, 28 Oct 2024 15:24:12 +0000
Message-ID: <351909.c2441900840@nixpkgs.nixlore.dev>
In-Reply-To: <351909@nixpkgs.nixlore.dev>
References: <351909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351909#issuecomment-2441900840
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Golbinex I was in the middle of looking if the unstable channel (master branch) needed the patch
So here is how things are usually done if also master needs the same changes:
- you create the PR pointing it to master, once it's merged you can attack the `backport release 24.05` label and CI is going to create the PR automatically

if it's only stable channels that needs the patch what you've done right now should be good.
But if also master needs this, you should change the branch to master, remove the backport reference in the title of the PR and once merged, assign the backport label and another pr should be created for backporting

you can read more here:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
