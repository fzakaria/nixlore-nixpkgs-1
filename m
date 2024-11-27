From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: migrate to a static user
Date: Wed, 27 Nov 2024 04:55:33 +0000
Message-ID: <359163.c2502773027@nixpkgs.nixlore.dev>
In-Reply-To: <359163@nixpkgs.nixlore.dev>
References: <359163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359163#issuecomment-2502773027
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t know if the owner would be automatically migrated?

systemd does some magic here in the case of `DynamicUser = true` that I forget the details of, specifically wrt setting perms, and I'm not sure if this carries over to when it's disabled (I doubt it).
