From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 22 Aug 2024 10:33:30 +0000
Message-ID: <324911.r2254147596@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#pullrequestreview-2254147596
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's totally fine I guess, as easier to maintain is somehow more important compared to the need to take care of rare cases (retro hardware, broken UEFI implementations, or maybe those struggling with broken optional ROMs on some cards).

As for XCP-ng, their XO-lite is on the way, so it's getting closer to the UX that VMware or Proxmox would provide. It does not support PVH though, at least for now.
