From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: make `rocmOverrideGfx` backward compatible
Date: Wed, 24 Jul 2024 16:10:59 +0000
Message-ID: <329561.c2248407862@nixpkgs.nixlore.dev>
In-Reply-To: <329561@nixpkgs.nixlore.dev>
References: <329561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329561#issuecomment-2248407862
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified locally that this fixes the issue by inspecting my `config.systemd.services.ollama.environment` for my system in nix repl both with and without this fix. Without the fix HSA_OVERRIDE_GFX_VERSION is missing and with the fix it shows up. This is with my config having environmentVariables.HSA_OVERRIDE_GFX_VERSION set and not having rocmOverrideGfx set.

Thanks for getting the fix make so quickly.
