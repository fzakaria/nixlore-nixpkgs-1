From: "MultiCoreNop" <MultiCoreNop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is heaven!
Date: Wed, 07 May 2025 19:49:43 +0000
Message-ID: <405030.c2860051042@nixpkgs.nixlore.dev>
In-Reply-To: <405030@nixpkgs.nixlore.dev>
References: <405030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405030#issuecomment-2860051042
X-GitHub-Login: MultiCoreNop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just do `echo NixOS is ${self.rev or self.dirtyRev or "womp womp"}`

But that would just print "womp womp" and not the hash.
