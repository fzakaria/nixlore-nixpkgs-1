From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Tue, 26 Mar 2024 08:31:26 +0000
Message-ID: <296454.c2019814354@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#issuecomment-2019814354
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh another thing, when we remove the `withTetrioPlus` flag, does that break the existing configuration of people that have it set to true? Or does nix just do nothing without erroring? I don't know how to test that.

True! Nice catch.

Let's see with @wackbyte (the maintainer) and have its point of view.
