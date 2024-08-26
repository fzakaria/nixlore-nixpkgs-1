From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.100 -> 550.107.02
Date: Mon, 26 Aug 2024 19:06:45 +0000
Message-ID: <330894.c2310881670@nixpkgs.nixlore.dev>
In-Reply-To: <330894@nixpkgs.nixlore.dev>
References: <330894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330894#issuecomment-2310881670
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, will it be back ported to 24.05? It's a kernel crash fix for my laptop, thanks.

It will not, since it will break running systems.

You can locally use a newer version of the driver through the `nvidiaPackages.mkDriver` helper.
