From: "Liassica" <Liassica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Tue, 07 Apr 2026 01:08:20 +0000
Message-ID: <364171.c4195858508@nixpkgs.nixlore.dev>
In-Reply-To: <364171@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#issuecomment-4195858508
X-GitHub-Login: Liassica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the idea is good. But we can't change the default. That will break things.

If this was changed to still default devNodes to `/dev/disk/by-id` (or make use of `system.stateVersion`) but with the option of setting it to null to use the updated behavior, would it be mergeable?
