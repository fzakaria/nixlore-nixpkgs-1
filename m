From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: pin uid/gid of jellyfin to 330
Date: Sat, 23 Mar 2024 10:57:13 +0000
Message-ID: <292327.c2016449872@nixpkgs.nixlore.dev>
In-Reply-To: <292327@nixpkgs.nixlore.dev>
References: <292327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292327#issuecomment-2016449872
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a usecase for identical IDs other than backup/transfer

Any service sharing files over multiple hosts. Like, using NFS to share files between multiple service instances.
