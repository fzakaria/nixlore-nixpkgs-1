From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 30.1-rc1 -> 30.1
Date: Sun, 23 Feb 2025 19:17:06 +0000
Message-ID: <384575.r2635721223@nixpkgs.nixlore.dev>
In-Reply-To: <384575@nixpkgs.nixlore.dev>
References: <384575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384575#pullrequestreview-2635721223
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To be clear, the fix for CVE-2024-53920 is included in 30.0.93 and not in this bump (30.1-rc1 -> 30.1).

---

We should also change the default Emacs version to 30 and probably remove old/insecure versions.  But that can be done in a follow-up PR.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
