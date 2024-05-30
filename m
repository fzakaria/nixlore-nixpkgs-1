From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Thu, 30 May 2024 14:42:25 +0000
Message-ID: <310373.c2139755814@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2139755814
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a bit more polished.
As an example, I gathered all relevant sources for CBQN in one single file, `sources.nix`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/bqn/cbqn/sources.nix
