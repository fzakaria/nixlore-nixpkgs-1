From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 22 Feb 2026 21:21:21 +0000
Message-ID: <404864.c3941731592@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3941731592
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been super active on Matrix recently, but if I interpret the recent comments here right, it seems that people on Matrix did (more or less) agree on `linuxPackages.systemd`, right? If so, I'd be happy to wait for the `libsystemd` treewide and then get back to work on this PR. Or does anyone have another idea on what I could do here to get this thing moving faster?

P.S.:

> systemd will introduce CO-RE queries once a breakage will occur but will not deal with it until it's proven to be an actual problem. Other projects' problems are not considered valid because systemd does not have the same usage.

If this is a statement from the systemd maintainers, the "hand-writing a minimal `vmlinux.h` for systemd" might be worth pursuing? I believe someone here PoCed that already. People did complain, pointing to the maintenance effort. But the systemd statement effectively implies that they will take care of the maintenance effort by introducing CO-RE when needed?
