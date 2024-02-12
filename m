From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardened: some packages checks fail in nix build
Date: Mon, 12 Feb 2024 19:33:20 +0000
Message-ID: <287194.c1939414759@nixpkgs.nixlore.dev>
In-Reply-To: <287194@nixpkgs.nixlore.dev>
References: <287194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287194#issuecomment-1939414759
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only reproduce this with hardening enabled (seems like @MrQubo also has it enabled from their metadata). Some related threads on Discourse:

* https://discourse.nixos.org/t/logrotate-config-fails-due-to-missing-group-30000/28501
* https://discourse.nixos.org/t/cant-rebuild-the-system/32802
