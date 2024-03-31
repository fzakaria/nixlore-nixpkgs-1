From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 31 Mar 2024 19:49:19 +0000
Message-ID: <300512.c2028888281@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2028888281
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any more details about my NixOS config that might be relevant that I could provide to help? `/tmp` where builds happen (to my knowledge) is part of my root subvolume on btrfs for me with mount options `rw,noatime,nodiratime,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1339,subvol=/@,x-initrd.mount` . What fs are you using for your builds? I feel like that might be relevant

I'll try a bunch of different ways to build libarchive (with different nixpkgs commits) myself to see if I can find anything relevant.
