From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 09:02:01 +0000
Message-ID: <362481.c2525548069@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2525548069
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we are at it, https://github.com/NixOS/nixpkgs/pull/361418 broke some images I was building in CI, because I was assigning labels to temp filesystems. We may want to also add an exception if temp file systems are given labels, or override the behaviour of setting device for temp file systems if a label is set. Not sure what the right choice is here. Do labels actually do anything for temp filesystems? 
> 

Can you elaborate? What do you mean by temp filesystems?

Setting the label while the device is also set did absolutely nothing before either, so I don't see how this can break something?
