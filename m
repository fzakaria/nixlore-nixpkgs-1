From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Wed, 05 Mar 2025 13:55:52 +0000
Message-ID: <383499.c2701018630@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2701018630
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too familiar with refactoring modules with breaking changes (`mkRemovedOptionModule`), so it would be nice if some other maintainers/commiters checked it out.

I asked on Matrix a week or so ago and was told there's no problem if it's on master/unstable. Either way I tried to make it fail loudly in this case, to avoid having the module build but then lead to issues starting the tunnel.
