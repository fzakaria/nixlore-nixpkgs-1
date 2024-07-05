From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set home directory parent tree permissions to 0755
Date: Fri, 05 Jul 2024 20:41:35 +0000
Message-ID: <324618.rc1667127728@nixpkgs.nixlore.dev>
In-Reply-To: <324618.rc1666063088@nixpkgs.nixlore.dev>
References: <324618@nixpkgs.nixlore.dev> <324618.rc1666063088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324618#discussion_r1667127728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl

We allow multiple related "atomic" commits per PR so we typically do not use squash merges to preserve the commits for the purposes of `git blame` and other git archaeology.

We can a squash merge if needed but it is easy to forget so it is better to leave it to the author – they can usually also come up with a more suitable commit message.
