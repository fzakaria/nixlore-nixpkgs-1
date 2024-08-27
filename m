From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Don't use rounds for ed25519 in example
Date: Tue, 27 Aug 2024 13:58:51 +0000
Message-ID: <337698.c2312645988@nixpkgs.nixlore.dev>
In-Reply-To: <337698@nixpkgs.nixlore.dev>
References: <337698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337698#issuecomment-2312645988
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait no, I confused this with `-b`. `-a` is for the encryption KDF rounds, which *do* make sense for ed25519... except they don't make any sense for host keys, as host keys can't have a passphrase!
