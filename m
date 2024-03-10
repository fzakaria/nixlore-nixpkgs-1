From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Sun, 10 Mar 2024 13:58:39 +0000
Message-ID: <278981.c1987242390@nixpkgs.nixlore.dev>
In-Reply-To: <278981@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#issuecomment-1987242390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my one slight remaining nit is that I now have to set `systemd.services.mollysocket.serviceConfig.EnvironmentFile` manually to keep part of my config in sops-nix, where before I had an option for that — but really that's not much of an issue

Are you worried about your Signal UUID landing in the Nix store?
