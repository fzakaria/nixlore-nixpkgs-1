From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 15:36:33 +0000
Message-ID: <387013.c2698050893@nixpkgs.nixlore.dev>
In-Reply-To: <387013@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#issuecomment-2698050893
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyways, AFAIK, /usr/bin/env is not available inside Nix sandbox.

It's not needed in the sandbox, this is a runtime file. I don't think we even need `/usr/bin/env` to be honest, as a user should have `fish` in their `PATH` if they're using this integration.
