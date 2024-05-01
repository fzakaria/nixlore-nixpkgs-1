From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Wed, 01 May 2024 22:09:46 +0000
Message-ID: <308348.c2089218171@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2089218171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's two issues I'm having with separate outputs: I'm not picking up vim plugins from the separate vim output for whatever reason, but more importantly Nix complains about cyclic dependencies if we reference the ruby output from the vim output, so we'd require duplicating them.

I'm not sure I understood this, but I trust you you made an effort and reached the correct conclusion. Removing the `ruby` output is definitely shouldn't be a big deal.
