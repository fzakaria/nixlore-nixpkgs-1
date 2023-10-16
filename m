From: "foxfriends" <foxfriends@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: syncat
Date: Mon, 16 Oct 2023 17:45:16 +0000
Message-ID: <261220.c1764971182@nixpkgs.nixlore.dev>
In-Reply-To: <261220@nixpkgs.nixlore.dev>
References: <261220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261220#issuecomment-1764971182
X-GitHub-Login: foxfriends
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i know nothing of packaging but, if it helps we could switch to using the `vendored-openssl` feature of git2 (https://github.com/rust-lang/git2-rs/blob/master/Cargo.toml). could do `vendored-libgit2` too

should be easy enough to turn those features on optionally at build time of syncat
