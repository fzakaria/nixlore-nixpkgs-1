From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {rmfakecloud, libbpf, pahole, bcc, bpftrace}: migrate to by-name
Date: Sun, 12 May 2024 10:04:51 +0000
Message-ID: <310571.c2106192793@nixpkgs.nixlore.dev>
In-Reply-To: <310571@nixpkgs.nixlore.dev>
References: <310571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310571#issuecomment-2106192793
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not, I guess. But some conflict did appear.

So I guess the git command does more behind the scenes magic than whatever github uses, both git merge and git rebase work fine locally :/
In that case I'll remove libbpf from this PR (because of the 1.4.2 update in staging that will also have a similar conflict); I'll re-open a PR just for libbpf later.
