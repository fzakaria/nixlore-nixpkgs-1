From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] cargo-show-asm: 0.2.29 -> 0.2.30
Date: Mon, 12 Feb 2024 15:07:36 +0000
Message-ID: <288298.c1938856005@nixpkgs.nixlore.dev>
In-Reply-To: <288298@nixpkgs.nixlore.dev>
References: <288298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288298#issuecomment-1938856005
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the rust version on 23.11 is too old for this.
```
error[E0562]: `impl Trait` only allowed in function and inherent method return types, not in `impl` method return types
   --> src/lib.rs:211:45
    |
211 |     fn lines(&self, range: Range<usize>) -> impl Iterator<Item = &str> {
    |                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #91611 <https://github.com/rust-lang/rust/issues/91611> for more information
```
