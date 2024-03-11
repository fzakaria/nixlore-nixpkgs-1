From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix test in writing-nixos-tests.section.md
Date: Mon, 11 Mar 2024 20:18:05 +0000
Message-ID: <294902.c1989360031@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902#issuecomment-1989360031
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that's not a derivation or anything that can be run, it's just a string literal wrapped in an attribute set.

that on it's own is a problem, examples should be self contained and callable via callPackage
