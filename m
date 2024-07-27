From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotify: init at 0.6.13
Date: Sat, 27 Jul 2024 08:51:44 +0000
Message-ID: <330286.c2254076499@nixpkgs.nixlore.dev>
In-Reply-To: <330286@nixpkgs.nixlore.dev>
References: <330286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330286#issuecomment-2254076499
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just testing if making a PR ready for review, makes the remote ref available. I struggle to understand why it can't find it.
```
git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=1 origin +refs/pull/330286/merge:refs/remotes/pull/330286/merge
fatal: couldn't find remote ref refs/pull/330286/merge
```
