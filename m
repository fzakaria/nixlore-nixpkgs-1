From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reproc x86_64-linux
Date: Tue, 16 Jan 2024 14:12:53 +0000
Message-ID: <281051.c1893827329@nixpkgs.nixlore.dev>
In-Reply-To: <281051@nixpkgs.nixlore.dev>
References: <281051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281051#issuecomment-1893827329
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sonic Pi is affected as well. We should probably `fetchpatch` https://github.com/DaanDeMeyer/reproc/commit/0b23d88894ccedde04537fa23ea55cb2f8365342 and https://github.com/DaanDeMeyer/reproc/commit/9f399675b821e175f85ac3ee6e3fd2e6056573eb in the `reproc` derivation. I will be able to make a PR in a few hours if no one else gets to it first

> FWIW stable builds for me but unstable fails

It's a GCC 13 regression. 23.11 is on GCC 12 and won't be affected
