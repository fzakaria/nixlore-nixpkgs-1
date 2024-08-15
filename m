From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: fix hash mismatch on case-insensitive filesystems
Date: Thu, 15 Aug 2024 13:21:08 +0000
Message-ID: <334347.c2291258665@nixpkgs.nixlore.dev>
In-Reply-To: <334347@nixpkgs.nixlore.dev>
References: <334347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334347#issuecomment-2291258665
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The subtle thing about reproducing steps in https://github.com/rust-lang/cargo/issues/14020 is that **you have to run `cargo package` on a case-insensitive FS**!
