From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vesktop: 0.4.4 -> 1.5.0
Date: Fri, 19 Jan 2024 00:44:14 +0000
Message-ID: <281669.c1899451746@nixpkgs.nixlore.dev>
In-Reply-To: <281669@nixpkgs.nixlore.dev>
References: <281669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281669#issuecomment-1899451746
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > though not a _majorly_ breaking release, this would still require all users on 23.11 to log back into discord again. i don't think this meets the backport criteria
> 
> That's true but unless you dismiss the update popup it will always annoy you to update, which is also probably not what we want

i kinda forgot about that 🫠
maybe we could patch this and make a manual backport? this would also prevent the same issue from happening while we wait for updates to get merged into `master`, similar to discord itself
