From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Thu, 18 Apr 2024 16:31:30 +0000
Message-ID: <273170.c2064466518@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-2064466518
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC when `channels.enable = false`, `NIX_PATH` is set to empty, and therefore I'd say it's the expected behaviour.

@nbdd0121 `nix.settings.nix-path` is setting the `nix-path` setting in `nix.conf`, which then causes the behavior wrt the `NIX_PATH` environment variable being discussed.<hr>That being said, is there a path forward for this? It's been sitting for quite a while 😕

Have we considered just nuking (or at least moving/automatically backing up/restoring a la nix-darwin) the channel data?
