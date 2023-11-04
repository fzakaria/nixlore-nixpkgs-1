From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.16.1 -> 1.16.2
Date: Sat, 04 Nov 2023 13:34:03 +0000
Message-ID: <265449.r1713770312@nixpkgs.nixlore.dev>
In-Reply-To: <265449@nixpkgs.nixlore.dev>
References: <265449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265449#pullrequestreview-1713770312
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 265449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- foot
- foot.debug
- foot.terminfo
- foot.themes

---

Also checked `foot.passthru.tests` since `nixpkgs-review` doesn't run them automatically, and `miriway.passthru.tests` (with #255029 applied) to see if it works inside a VM test. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
