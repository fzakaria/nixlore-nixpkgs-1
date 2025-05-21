From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.googleapis-common-protos: 1.69.2 -> 1.70.0
Date: Wed, 21 May 2025 00:18:03 +0000
Message-ID: <409200.c2896113849@nixpkgs.nixlore.dev>
In-Reply-To: <409200@nixpkgs.nixlore.dev>
References: <409200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409200#issuecomment-2896113849
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> git rebase -i origin/python-updates
> ```
> 
> and then drop every line that picks a commit but yours.
> 
> This is because python-updates is probably a thousand commits behind staging, but we don't want to introduce those commits now, because they cause too many rebuilds.

Thanks, I really appreciate it.
