From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebird_2_5
Date: Mon, 26 May 2025 13:05:22 +0000
Message-ID: <371460.c2909691609@nixpkgs.nixlore.dev>
In-Reply-To: <371460@nixpkgs.nixlore.dev>
References: <371460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371460#issuecomment-2909691609
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds, when using `gcc13Stdenv` as stdenv
```nix
firebird_2_5.override { stdenv = gcc13Stdenv; }
```
