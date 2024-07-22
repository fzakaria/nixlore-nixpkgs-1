From: "a1994sc" <a1994sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: add shell completion
Date: Mon, 22 Jul 2024 11:34:16 +0000
Message-ID: <328975.c2242739372@nixpkgs.nixlore.dev>
In-Reply-To: <328975@nixpkgs.nixlore.dev>
References: <328975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328975#issuecomment-2242739372
X-GitHub-Login: a1994sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you guard the generation of the completions for cross-compilation, e.g. `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`?

I'm not 100% sure you mean by this, do you mind elaborating?

> Also, the most common practice is to generate and install shell completions in one step, without temp files, see for example #327130 .

Sure, I can update the PR in a little bit, thank you.
