From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Thu, 25 Jan 2024 06:36:28 +0000
Message-ID: <280322.c1909441595@nixpkgs.nixlore.dev>
In-Reply-To: <280322@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#issuecomment-1909441595
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this should be completely ready now.

pings for maintainers of affected modules:

- `nixos/modules/services/networking/{jitsi-videobridge.nix,jicofo.nix,jibri/default.nix}`: Jitsi team - @cleeyv, @ryantm, @Lassulus, @yayayayaka
- `nixos/modules/services/web-apps/suwayomi-server.nix`: @RatCornu
