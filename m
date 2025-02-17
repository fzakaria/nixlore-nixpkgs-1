From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Mon, 17 Feb 2025 08:17:55 +0000
Message-ID: <382282.c2662359320@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2662359320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and applying the relevant fix

Upstream made two more commits yesterday after the one that was picked already, which are labeled as "and should be included if cherry-picking...". There have also been other commits since 17.3 et. al, which I don't exactly know whether we should pick them or not.

Thus, I'd rather wait for the tag to be safe.
