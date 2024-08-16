From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Fri, 16 Aug 2024 03:29:29 +0000
Message-ID: <333948.rc1719249167@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1713073339@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1713073339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1719249167
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/0000-xen-remove-figs-4.18.patch b/pkgs/applications/virtualization/xen/4.18/0000-xen-remove-figs-4.18.patch

So, turns out we didn't need fig2dev at all. I've just dropped the dependency, and though it says "some documentation won't be built", that is mostly a lie.
