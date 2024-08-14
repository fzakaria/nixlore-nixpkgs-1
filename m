From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 12:15:44 +0000
Message-ID: <324911.c2288584755@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2288584755
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, GRUB PVH just works? I thought we still needed to build the appropriate image in #121514.

Oh, I just forgot to mention that the grub-pvh binary I'm booting DomUs with is built externally😅. I'm aware of #121514, and also encountered failures when trying to generate a working image from the GRUB binary Nixpkgs have provided, so I made one inside a Docker container.
