From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 02:58:38 +0000
Message-ID: <370445.c2568635076@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568635076
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would still prefer to split this into multiple PRs so they can go to master and automatically merge with staging. Doing the other way around increases the risk of having merge conflicts in the staging-next iteration. Also, if you do 6 PRs with about 20 packages per PR, I think it will be easy to reduce the rebuilds count of each of them to a reasonable level.
> 
> (Of course, touching Go compilers or packages in #362234 will give you a huge rebuilds count; these are then the changes that need to be sent to staging)

I can try breaking off the small rebuilds into a master PR
