From: "CakeVision" <CakeVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: Couldn't register callback via update-desktop-database: No such file or directory (os error 2)
Date: Wed, 16 Apr 2025 07:08:28 +0000
Message-ID: <375347.c2808605966@nixpkgs.nixlore.dev>
In-Reply-To: <375347@nixpkgs.nixlore.dev>
References: <375347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375347#issuecomment-2808605966
X-GitHub-Login: CakeVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run into this and fixed it, I think an easy fix is to install `desktop-file-utils`, which provides that binary that you are missing.
> 
> Maybe in the future enabling cloudflare-warp could include that package as well 🤔
> 
> I'm not sure if that's actually the fix since I did this a couple of months ago so I don't remember quite well.
> 
> Hope it's useful

this did fix my issue, great suggestion and to address what @marcusramberg said, yeah I have an i3 setup so my potato can be usable :)
