From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Tue, 06 Aug 2024 15:36:55 +0000
Message-ID: <331398.c2271589006@nixpkgs.nixlore.dev>
In-Reply-To: <331398@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#issuecomment-2271589006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I've polished up the test a little and included a test for overriding the copyright string. I think this is ready for review. Thanks for your support so far!

I've checked the tests pass; both `nix-build -A tests.dotnet` and `nix-build -A tests.dotnet.final-attrs` build ok.
