From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: add dynamic game-password and login credentials loading
Date: Sat, 18 Nov 2023 18:55:33 +0000
Message-ID: <267445.c1817596149@nixpkgs.nixlore.dev>
In-Reply-To: <267445@nixpkgs.nixlore.dev>
References: <267445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267445#issuecomment-1817596149
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe something like https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/yggdrasil.nix#L60 would be nicer, since it would allow arbitrary config values inside the config, you could then always merge the config with the configFile and put it into a well known location (like /etc/factorio?)
