From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Wed, 10 Jul 2024 13:44:37 +0000
Message-ID: <325615.c2220549501@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2220549501
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "7.x" was just a placeholder for something like "7.0" or "7.12"
> 
> we need to figure out what was the first version where the patched file appeared
> 
> oddly enough, rocksdb changelog mentions liburing already in 6.21.0, but I guess the patch does not apply there

they might have used it but didn't have the cmake file in source when I looked the other day.
