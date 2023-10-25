From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: add removeAbiSuffix, use it
Date: Wed, 25 Oct 2023 20:36:43 +0000
Message-ID: <262838.c1780016069@nixpkgs.nixlore.dev>
In-Reply-To: <262838@nixpkgs.nixlore.dev>
References: <262838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262838#issuecomment-1780016069
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit is required in order to exploit that discovery to add automatic detection of ILP32 platforms (64-bit void*, 32-bit int, like the Apple Watch and MIPS n32) to Nix.

I thought GNU config was handling those in a different (also weird) way?
