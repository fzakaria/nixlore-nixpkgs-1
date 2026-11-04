From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Wed, 04 Nov 2026 07:55:47 +0000
Message-ID: <410836.c6625680066@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-6625680066
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it wont be getting updated by the author nor is it mergable in its current state as deps have changed and it fails to compile.

I've personally moved away from mcpo, and I'm removing it from my configuration but as i created a module for nix and hm to run it as a service i though id share a the commit removing it for for anyone who is still using or wanting to use this.

Sidenote that i had also added a patch to fix a past compile issue but theres another due to fastmcp updates which i havent fixed (and is why im removing it now).

Commit: https://github.com/DaRacci/nix-config/commit/fd92278acf6c8d8838cae1d15aa275040993c734

Due to this lack of action it also makes sense to close at this time, if someone wants to volunteer to continue this, in that case please reopen a new PR and ping myself I'd still be happen to help review it.
