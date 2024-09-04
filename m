From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Wed, 04 Sep 2024 13:23:13 +0000
Message-ID: <339303.c2329037866@nixpkgs.nixlore.dev>
In-Reply-To: <339303@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#issuecomment-2329037866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about alternatives to this, what if there was an alternative to `replaceVars` that doesn't return a derivation, but rather a command string, which when run returns the substituted path? Then one should be able to use `placeholder` for derivations to refer to themselves in replacements.

Edit: Or rather, it should return a list of command and arguments to run.
