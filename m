From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Wed, 17 Jul 2024 17:22:31 +0000
Message-ID: <323613.c2233821361@nixpkgs.nixlore.dev>
In-Reply-To: <323613@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#issuecomment-2233821361
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and it would take for example `unset NIX_PATH` in a `shellHook` to cause these warnings to be printed?

Apologies, I've only just now realized that you meant the warnings printed by Nix, not the ones printed by the activation script added here.

And... I can no longer recall how I got Nix to print those warnings. :facepalm:
