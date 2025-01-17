From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` requires too strict assertions.
Date: Fri, 17 Jan 2025 16:47:14 +0000
Message-ID: <370825.c2598770213@nixpkgs.nixlore.dev>
In-Reply-To: <370825@nixpkgs.nixlore.dev>
References: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825#issuecomment-2598770213
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @dmayle . Indeed it was a restriction on lego to date.

I would prefer to keep the assertion however. For most users, it's useful to get a clear error during nix compilation as to why their cert configuration may be invalid. What I would prefer to do is support a specific value being set in the email field (e.g. "from_environment") which explicitly acknowledges that you want to read the email from the env. How do you and @mainrs feel about this?
