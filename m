From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sat, 09 Dec 2023 15:30:28 +0000
Message-ID: <272199.c1848440624@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848440624
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, I am not asking to stop sending PRs, I am asking that if a reasonable github field is available, that it is filled.

As I am not able to find in the commit history the merge commit of your introduction as a maintainer (improper squash and merge?), I am not even able to read the prior discussion on the matter.

Either case, not having your GitHub when it clearly exist makes any automation relying on this field impossible to build.

We can conclude that we should leave this field optional but I cannot make any promise that any automation will take into account the special case that you are in all of nixpkgs, hence, why I recommended to consider stepping out of maintenance.

I don't like GitHub either but this is the collaboration platform, if you don't want to participate socially in this, this will make everyone's life harder every time we need to reach you out. I am not in favor of that.
