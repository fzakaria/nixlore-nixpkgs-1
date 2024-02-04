From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: make compatible with NIXOS_OZONE_WL
Date: Sun, 04 Feb 2024 00:48:18 +0000
Message-ID: <282597.c1925504767@nixpkgs.nixlore.dev>
In-Reply-To: <282597@nixpkgs.nixlore.dev>
References: <282597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282597#issuecomment-1925504767
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings @prTopi 

tests pass https://github.com/NixOS/nixpkgs/pull/286160

to get x86 tests passing you just need to rebase on latest master, and for aarch64 i've just disabled tests for now
