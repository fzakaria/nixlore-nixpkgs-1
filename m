From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Sat, 21 Sep 2024 08:16:46 +0000
Message-ID: <341357.c2365056657@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2365056657
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we could add something that simply does a `bootctl set-default` on each activation
> 
> Not sure how that would fulfill the request given that it is about bypassing systemd-boot or any other boot loader

I think this should only use EFI variables, which are not really coupled to systemd-boot?
