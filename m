From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 22 Feb 2026 22:02:02 +0000
Message-ID: <404864.c3941789557@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3941789557
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If so, I'd be happy to wait for the libsystemd treewide and then get back to work on this PR. Or does anyone have another idea on what I could do here to get this thing moving faster?

It's ultimately blocked on the libsystemd treewide, yep.

> If this is a statement from the systemd maintainers, the "hand-writing a minimal vmlinux.h for systemd" might be worth pursuing? I believe someone here PoCed that already. People did complain, pointing to the maintenance effort. But the systemd statement effectively implies that they will take care of the maintenance effort by introducing CO-RE when needed?

I understood that no one want to take the maintenance churn so we should stick to the original plan except if someone wants to sign up for this (and has a realistic chance to stick to it).
