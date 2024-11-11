From: "ChrisPWillAtl" <ChrisPWillAtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request:mergiraf
Date: Mon, 11 Nov 2024 02:24:14 +0000
Message-ID: <354822.c2467107293@nixpkgs.nixlore.dev>
In-Reply-To: <354822@nixpkgs.nixlore.dev>
References: <354822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354822#issuecomment-2467107293
X-GitHub-Login: ChrisPWillAtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had experience packaging a Rust tool yet, so keep in mind these are just debugging help questions, but based on https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md did you try running with `lib.fakeSha256` first to get the correct hashes? Also, did you copy the `Cargo.lock` file into the directory as recommended?
