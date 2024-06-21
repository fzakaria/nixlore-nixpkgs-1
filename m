From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `services.scrutiny.collector.enable` to `true` by default if Scrutiny is enabled
Date: Fri, 21 Jun 2024 02:20:14 +0000
Message-ID: <321388.c2181858398@nixpkgs.nixlore.dev>
In-Reply-To: <321388@nixpkgs.nixlore.dev>
References: <321388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321388#issuecomment-2181858398
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can have the collector running on one machine and web app on another, as with any other client-server model.

BTW when creating issues about a module, you'll want to tag the applicable maintainers:
https://github.com/NixOS/nixpkgs/blob/3ed0e6824c1a677493e86904a9f7472fcef5b46a/nixos/modules/services/monitoring/scrutiny.nix#L216
