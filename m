From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sat, 04 Nov 2023 00:04:54 +0000
Message-ID: <264071.c1793256254@nixpkgs.nixlore.dev>
In-Reply-To: <264071@nixpkgs.nixlore.dev>
References: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071#issuecomment-1793256254
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep you are totally correct that's the commit which breaks! As for what changed with zfs 2.2.0 I have no clue...
