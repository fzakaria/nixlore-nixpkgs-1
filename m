From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 24.11: services.zfs.autoReplication broken due to incompatible zfs-replicate
Date: Sat, 28 Dec 2024 03:02:39 +0000
Message-ID: <368276.c2564151646@nixpkgs.nixlore.dev>
In-Reply-To: <368276@nixpkgs.nixlore.dev>
References: <368276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368276#issuecomment-2564151646
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is already included in nixpkgs, it just need to be backported to 24.11.

What is the process of that, should I mark the PR with label "backport release 24.11" ?
