From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Thu, 06 Feb 2025 15:56:07 +0000
Message-ID: <365194.c2640224432@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#issuecomment-2640224432
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rc-zb @SuperSandro2000 did this PR change the distribution of `.boot` files from standalone to embedded in executable? I can no longer build the rust `racket-sys` bindings due to those missing and I can't actually find them manually any more.
edit: Yes, .rackboot is embedded into the executable now. Was this intended? I'm guessing that they either made this the default in 8.15 or it's auto-enabled if it finds some optional dependency that it didn't have before..
