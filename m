From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Tue, 14 May 2024 20:00:47 +0000
Message-ID: <311069.c2111042672@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2111042672
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM if you could rebase away the fixup.

> I find it odd to talk about “warning fatigue” in that context, since it's usually meant for warnings emitted in nix evaluation.

It's a concept that's applicable to all warnings. Eval warnings can be more visible, so it's worse there. Still bad in build logs though.

> In any case, we could easily just not emit the warning at all unless `versionCheck` if that's a blocker

Let's just fix it first. We can get into friendly nudging later.
