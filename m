From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: disable native compilation on Darwin"
Date: Tue, 08 Jul 2025 21:14:08 +0000
Message-ID: <423403.r2999120282@nixpkgs.nixlore.dev>
In-Reply-To: <423403@nixpkgs.nixlore.dev>
References: <423403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423403#pullrequestreview-2999120282
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I can verify that this works on an aarch64-darwin system.

---

I do not think this is fixed by the libarchive 3.8.0 bump though.  That bump is unlikely to solve the duplicated RPATH issue.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
