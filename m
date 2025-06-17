From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 1.4.1 -> 2.0.1
Date: Tue, 17 Jun 2025 15:11:35 +0000
Message-ID: <415527.c2980770093@nixpkgs.nixlore.dev>
In-Reply-To: <415527@nixpkgs.nixlore.dev>
References: <415527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415527#issuecomment-2980770093
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next reaction version will use $CC to build the C binaries, so I'll just wait for the new release I think.

@pbsds I don't see how to use gccStdenv within rustPlatform.buildRustPackage :/

I may also remove support for darwin, as reaction is primarily designed for servers, and I doubt anyone is using it on darwin.
