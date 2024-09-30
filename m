From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate packages maintained by ivankovnatsky to by-name
Date: Mon, 30 Sep 2024 14:35:03 +0000
Message-ID: <345512.c2383388943@nixpkgs.nixlore.dev>
In-Reply-To: <345512@nixpkgs.nixlore.dev>
References: <345512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345512#issuecomment-2383388943
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it intended to be the _actual_ treewide move, or simply your packages? If it's the latter I think it'd be preferable to simply let the full move take care of it later.

I ripped the PR name of this: https://github.com/NixOS/nixpkgs/pull/341412. But, yeah, you're right, should remove that scope. I would like to help out to minimize potential uses when the full move takes place if possible. And at least handle my own for now.
