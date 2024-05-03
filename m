From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Fri, 03 May 2024 11:54:08 +0000
Message-ID: <308642.c2092851435@nixpkgs.nixlore.dev>
In-Reply-To: <308642@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#issuecomment-2092851435
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbraud Indeed, it’s fetchpatch-ed in the zfs update commit as it’s an incompatible change that only works in concert with the zfs update.

Ah thanks.  I missed it because I looked at c6a3a06e5dec34aaaf80576760a81973644e3864 when it's in a1dcb54257af49396329dc8467a465b21d7746b9... which makes more sense anyhow, that way everything builds on every commit  :)

PS: Confirmed `py-libzfs` builds now
