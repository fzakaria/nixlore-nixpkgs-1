From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 15:23:23 +0000
Message-ID: <366556.c2554595199@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#issuecomment-2554595199
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just set this back to `set -e`? I believe that most closely matches `nix build` behaviour.

Since we don't have any issues with `pipefail` I'd be tempted to leave it, but I guess since there's no piping, we also don't really have a reason to leave it in.

Guess I'll remove it then.
