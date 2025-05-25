From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 19:26:14 +0000
Message-ID: <388463.c2908029385@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2908029385
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started typing this comment about how that would mean 2 breaking changes, but looking at the diff again (highly recommend hiding whitespace when reviewing the 2.4 commit), I don't think that's breaking - only the RFC42 `settings` option is

so yeah, that might be a good idea

I'll rebase this, drop the last commit & open a follow-up PR for the `settings` option

#410912
