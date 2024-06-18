From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Tue, 18 Jun 2024 22:27:07 +0000
Message-ID: <307068.c2177192474@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2177192474
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > YI, there's a pretty nasty bug / non-obvious behavior in upstream systemd 256 involving the invocation of `systemd-tmpfiles --purge`: [systemd/systemd#33349](https://github.com/systemd/systemd/issues/33349)
> 
> It's resolved as 256.1 is out. So should this be unblocked then?

I think so, once it's updated to 256.1. Eagerly waiting for this release :D
