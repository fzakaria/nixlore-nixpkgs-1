From: "eliminmax" <eliminmax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 12:38:12 +0000
Message-ID: <300028.c2028040684@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2028040684
X-GitHub-Login: eliminmax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debian decided to roll back to 5.3.1, as 5.4.6 still includes a lot of potentially compromised commits: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1068024
> 
> Perhaps they could be used as a source repository. That rollback is not going to be easy, however.
> 
> I assume dropping the dep on xz entirely is functionally impossible?

Debian contributors are discussing that possibility, it's not definitive yet as far as I can tell.

*Disclaimer: I'm a Debian user trying to make sense of the situation, not (yet) a Debian contributor, and not a Nix user.*
