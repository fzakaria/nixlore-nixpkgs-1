From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cockpit parameter services.cockpit.port is not honored anymore
Date: Fri, 17 Jan 2025 22:51:18 +0000
Message-ID: <371245.c2599337291@nixpkgs.nixlore.dev>
In-Reply-To: <371245@nixpkgs.nixlore.dev>
References: <371245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371245#issuecomment-2599337291
X-GitHub-Login: elratt0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll see what I can do. I am not that accustomed yet as how to override `nixos/modules/services/monitoring/cockpit.nix` locally to test if the above would work in the config-section (with cfg.port instead of "80").
