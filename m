From: "anotherhadi" <anotherhadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Wed, 19 Mar 2025 17:02:36 +0000
Message-ID: <391310.c2737413409@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2737413409
X-GitHub-Login: anotherhadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the systemd definition (`nixos/modules/services/web-apps/glance.nix`) would fix the issue. Do you mind testing if it does?

I'm not sure how to test this, however I tried with `sudo systemctl edit --runtime glance.service` and get the output `glance.service: Failed to set up mount namespacing: /proc/filesystems: No such file or directory`
