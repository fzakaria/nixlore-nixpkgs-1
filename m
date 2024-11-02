From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:45:00 +0000
Message-ID: <353131.c2453012369@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453012369
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, great. Already prepared a change for this that only touches `add-hardening.sh`.

Can you open a draft PR with that already? I think we might need to look at all places where `NIX_HARDENING_ENABLE` is used.
