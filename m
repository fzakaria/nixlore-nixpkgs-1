From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 14:02:54 +0000
Message-ID: <394068.c2930885169@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2930885169
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next has not been merged into unstable yet, so unstable doesn't have the fix yet.
Also, it's a "fix" because it just falls back to the non-custom certificate if it cannot read it, which, I expect, is not what you really want.

---

Also, is this happening with `sandbox=true` or `sandbox=false`?
I expected this behaviour with `sandbox=true`, but not with `sandbox=false`.
Can you confirm which is value you are using currently?
