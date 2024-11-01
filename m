From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename `openzfs_unstable` to `openzfs_staging`
Date: Fri, 01 Nov 2024 04:55:10 +0000
Message-ID: <342339.c2451292487@nixpkgs.nixlore.dev>
In-Reply-To: <342339@nixpkgs.nixlore.dev>
References: <342339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342339#issuecomment-2451292487
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I think it’s a bit crazy to run a pre-release version of a filesystem just to use a newer Kernel version, but that’s me, and everyone has different trade-offs for their use-cases.)

The use case here is usually something like
1. My \<hardware> is essentially unusable on \<current kernel>
2. My \<hardware> isn't unusable on \<latest kernel>
3. The comparative disadvantage is worthwhile to have usable \<hardware>

For instance, the only reason I'm on unstable zfs is because the alternative is constant kernel panics from my graphics card... There really isn't an alternative.
