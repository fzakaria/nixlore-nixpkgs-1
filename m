From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Thu, 05 Sep 2024 15:29:15 +0000
Message-ID: <339709.c2332020037@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709#issuecomment-2332020037
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, I was able to build this with `nix build '.#glamoroustoolkit'` in the nixpkgs repo.

Ahh, I've been using:
```
nix-build -E '((import <nixpkgs> {}).callPackage(import ./default.nix) {})'
```
`nix build '.#glamoroustoolkit'` also works for me.

I'll try updating the PR and see if it makes OfBorg happy.

Thanks for clarifying!
