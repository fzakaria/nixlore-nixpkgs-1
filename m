From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: fail hard without target run
Date: Tue, 04 Feb 2025 10:54:56 +0000
Message-ID: <378909.c2633552058@nixpkgs.nixlore.dev>
In-Reply-To: <378909@nixpkgs.nixlore.dev>
References: <378909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378909#issuecomment-2633552058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> especially also because there's a bunch of [these failures](https://github.com/NixOS/nixpkgs/actions/runs/13130985500) recently, which are very opaque to the PRs not getting processed due to it

They seem to indicate a problem with GHA being overloaded, imho. They roughly appeared at the same time \* when we enabled running eval on all commits on master / staging. This is probably pure coincidence and not related, but I still wonder whether anyone knows more about the source of those failures and whether we can do anything about them?

There were times when those happened on almost every push...

\* to be fair, that was also the time when GitHub Actions announced the new public beta of their arm linux runners. So maybe stuff for GHA actions changed on a bigger scale and this is entirely unrelated to us.
