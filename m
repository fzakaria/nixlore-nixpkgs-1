From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.0 -> 5.5.6
Date: Thu, 17 Oct 2024 22:34:07 +0000
Message-ID: <338600.c2420734307@nixpkgs.nixlore.dev>
In-Reply-To: <338600@nixpkgs.nixlore.dev>
References: <338600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338600#issuecomment-2420734307
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested again - it could have been a mesa or kernel issue.

Works fine now on kernel 6.11.2 / mesa 24.2.2

Result of `nixpkgs-review pr 338600` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- miru
