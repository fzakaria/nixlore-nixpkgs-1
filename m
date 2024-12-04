From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 00:07:51 +0000
Message-ID: <361573.c2515843172@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2515843172
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please rebase as to not include de version upgrades of kernels. (Just merged into the main branch)

A rebase is not necessary/wouldn't do anything. You only still see alyssa's commits due to a quirk of the GH UI because it doesn't re-calculate the diff if master is changed. If I pushed the exact same commit ID now, GH would re-calculate against the new master and not show alyssa's commits as new changes.

The merge commit would be the exact same no matter what the GH UI shows.
