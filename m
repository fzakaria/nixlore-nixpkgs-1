From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Fri, 03 Nov 2023 06:42:01 +0000
Message-ID: <265121.c1791952404@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1791952404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a duplicate of

- https://github.com/NixOS/nixpkgs/issues/264989

There is a test case for that bug in

- https://github.com/NixOS/nixpkgs/pull/264992

and a fix in

- https://github.com/NixOS/nixpkgs/pull/264976
