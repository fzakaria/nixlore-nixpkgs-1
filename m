From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-darwin.stdenv
Date: Sat, 30 Mar 2024 00:11:40 +0000
Message-ID: <273442.c2027836664@nixpkgs.nixlore.dev>
In-Reply-To: <273442@nixpkgs.nixlore.dev>
References: <273442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273442#issuecomment-2027836664
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, cross-compilation from Linux to Darwin is unlikely to be supported anytime soon. There are some challenges with tooling that would need to be solved (beyond just what needs fixing in nixpkgs). 😕
