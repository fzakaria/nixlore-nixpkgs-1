From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: pin uid/gid of jellyfin to 330
Date: Sat, 23 Mar 2024 00:12:52 +0000
Message-ID: <292327.c2016207878@nixpkgs.nixlore.dev>
In-Reply-To: <292327@nixpkgs.nixlore.dev>
References: <292327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292327#issuecomment-2016207878
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't `/var/lib/nixos/uid-map` and `/var/lib/nixos/gid-map` _exactly_ what this is for?

They are for `stable` ids, not `identical` ids across multiple hosts.
