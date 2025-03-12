From: "brandtkeller" <brandtkeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Wed, 12 Mar 2025 23:43:39 +0000
Message-ID: <388272.c2719362713@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#issuecomment-2719362713
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted to source build. Kept `doCheck` as `false` currently as there is an issue with unit tests and a standard nix environment when I was testing locally.  Will need to look further into this to determine why that is.
