From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Tue, 09 Jul 2024 05:11:09 +0000
Message-ID: <325615.c2216539594@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2216539594
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `patches = []` is not a good fix because it nukes all other patches added possibly later
> 
> the good way how to fix it is to add condition on version and thus try to patch only the versions where we know the file exists.

Not sure why we'd need new patches for an old release. But, that's definitely another way of making sure we don't apply a patch to any versions that don't need it. Just pointing out why those packages are failing.
