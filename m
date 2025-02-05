From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: 6.12 -> 6.13
Date: Wed, 05 Feb 2025 09:26:43 +0000
Message-ID: <379132.c2636185806@nixpkgs.nixlore.dev>
In-Reply-To: <379132@nixpkgs.nixlore.dev>
References: <379132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379132#issuecomment-2636185806
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single rebuild, apparently. `nixpkgs-review` needs to _evaluate_ everything which is how you get an OOM, builds can be done one-by-one.
