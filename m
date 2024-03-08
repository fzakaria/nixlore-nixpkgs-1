From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.20.1 -> 0.20.2
Date: Fri, 08 Mar 2024 01:07:19 +0000
Message-ID: <294154.r1923851637@nixpkgs.nixlore.dev>
In-Reply-To: <294154@nixpkgs.nixlore.dev>
References: <294154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294154#pullrequestreview-1923851637
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!
Changelog is just a "security" patch that checks /sys/kernel/kheaders.tar.xz is owned by root before extracting it -- I'm not quite sure how a path in /sys could be messed with but who knows what folks do with containers or whatsnot... At the very least it shouldn't break anything so good for me.
Might want to backport to stable branches afterwards if we consider that to really be a security fix.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
