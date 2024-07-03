From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix PermissionError when using sops-nix
Date: Wed, 03 Jul 2024 16:08:38 +0000
Message-ID: <324034.c2206714962@nixpkgs.nixlore.dev>
In-Reply-To: <324034@nixpkgs.nixlore.dev>
References: <324034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324034#issuecomment-2206714962
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like the "revert the commit" solution, but it could be a quick fix waiting for an upstream solution.

Also, this config class comes from `pydantic` which is somewhat linked to a configuration file at runtime, maybe there is a way to change this config in the file directly.
https://github.com/mealie-recipes/mealie/blob/7931e383b2fbeef37d0850607a84e755f949570c/mealie/core/settings/settings.py#L263

I'm not really available to investigate this now, but I'll check it out when I come back.
In the mean time @anoadragon453 I let you decide whether you find this acceptable or not, at least as a temporary fix.
