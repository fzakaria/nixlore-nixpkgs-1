From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 6.1 -> 6.6
Date: Tue, 13 Feb 2024 17:11:44 +0000
Message-ID: <285845.c1942031938@nixpkgs.nixlore.dev>
In-Reply-To: <285845@nixpkgs.nixlore.dev>
References: <285845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285845#issuecomment-1942031938
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We discussed this a bit starting from [#284724 (comment)](https://github.com/NixOS/nixpkgs/pull/284724#issuecomment-1914937900). tl;dr, the next ZFS patch release will support these kernels. Normally I'd say we don't care about out-of-tree modules, but since it seems like this is imminent, I think on balance we might as well wait a week or two.

[2.2.2](https://github.com/openzfs/zfs/releases/tag/zfs-2.2.2) already supports the 6.6 release.
