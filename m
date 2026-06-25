From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: catatonit removed, preexisting containers broken
Date: Thu, 25 Jun 2026 14:56:38 +0000
Message-ID: <350186.c4800745869@nixpkgs.nixlore.dev>
In-Reply-To: <350186@nixpkgs.nixlore.dev>
References: <350186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350186#issuecomment-4800745869
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my own workaround for this issue is setting `virtualisation.containers.containersConf.settings.engine.init_path = lib.mkForce "/run/current-system/sw/bin/catatonit";` and adding `catatonit` to `environment.systemPackages`. i believe this should be the default.
