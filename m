From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Fri, 07 Mar 2025 00:12:51 +0000
Message-ID: <387705.c2705220853@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-2705220853
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've used with zfs, btrfs and dir storage.

> Failed to mount "/sys/fs/cgroup"

Why don't you have cgroups? Are you using a custom kernel?
