From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Wed, 22 May 2024 14:39:41 +0000
Message-ID: <313539.c2124975214@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#issuecomment-2124975214
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this allow us to get rid of `architectures.nix`? It's really annoying to have to extend that list with boilerplate when adding new architectures.

Yeah bottom line is I want a unified way of doing things. If we are doing this, then I think it's a hard requirement that is replaces `architecture.nix`. Having multiple ways of specifying things was exactly the sort of thing that the big `lib/systems` reorg I did was supposed to solve --- I don't want it creeping back.
