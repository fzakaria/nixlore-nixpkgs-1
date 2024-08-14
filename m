From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: fix hash mismatch on case-insensitive filesystems
Date: Wed, 14 Aug 2024 14:48:48 +0000
Message-ID: <334347.c2289027491@nixpkgs.nixlore.dev>
In-Reply-To: <334347@nixpkgs.nixlore.dev>
References: <334347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334347#issuecomment-2289027491
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does upstream really intend for there to be two differently capitalized READMEs though

Looks like so.

---

Merge conflicts are resolved.  I have verified that the hash is the same on both linux and darwin.  Let's merge this.
