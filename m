From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 01:49:06 +0000
Message-ID: <300028.c2027868441@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027868441
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian decided to roll back to 5.3.1, as 5.4.6 still includes a lot of potentially compromised commits: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1068024

Perhaps they could be used as a source repository. That rollback is not going to be easy, however.

I assume dropping the dep on xz entirely is functionally impossible?
