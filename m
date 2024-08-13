From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: fix hash mismatch on case-insensitive filesystems
Date: Tue, 13 Aug 2024 16:47:59 +0000
Message-ID: <334347.c2286689113@nixpkgs.nixlore.dev>
In-Reply-To: <334347@nixpkgs.nixlore.dev>
References: <334347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334347#issuecomment-2286689113
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which upstream do you mean?

Presumably, the issue is in `cargo`.  I just linked two `cargo` issues in https://github.com/NixOS/nixpkgs/issues/308089#issue-2272419543.  `cargo` maintainers [think][1] they have not come to a conclusion on if it should be fixed and what the right constraints are.  So I will not fix this in `cargo`.  Fixing this in Nixpkgs eases the burden of bumping to new version a lot.

[1]: https://github.com/rust-lang/cargo/pull/13885#issuecomment-2100608385
