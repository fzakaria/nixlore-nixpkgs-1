From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Fri, 16 Aug 2024 16:12:54 +0000
Message-ID: <334854.rc1720046595@nixpkgs.nixlore.dev>
In-Reply-To: <334854@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1720046595
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/cargo-lock.patch b/pkgs/by-name/re/rerun/cargo-lock.patch

Don't you also need to patch `Cargo.toml` and its `rust-version`?
