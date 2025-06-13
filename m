From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Fri, 13 Jun 2025 17:04:42 +0000
Message-ID: <416072.c2970983653@nixpkgs.nixlore.dev>
In-Reply-To: <416072@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#issuecomment-2970983653
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks better, i can call the updater from `nix-update` now and can build again.

Huh. I didn't push any changes that'll fix `nix-update` though.  I wonder if it was the stderr output due to forgotten `set -x`.
