From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: pin uid/gid of jellyfin to 330
Date: Sat, 23 Mar 2024 14:03:00 +0000
Message-ID: <292327.c2016503884@nixpkgs.nixlore.dev>
In-Reply-To: <292327@nixpkgs.nixlore.dev>
References: <292327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292327#issuecomment-2016503884
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Sandro. 

This PR got me thinking, I should never use NixOS for multi-host. And rely on Kubernetes for that. NixOS is not suitable for such use case.
