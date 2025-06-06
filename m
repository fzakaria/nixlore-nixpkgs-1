From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Fri, 06 Jun 2025 09:10:42 +0000
Message-ID: <412414.c2948601839@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#issuecomment-2948601839
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did have a question about how setting `services.karakeep.environmentFiles` from within the module works.

I found this behavior in another module, I'll try to find it. I thought it made sense to use the default behavior of option merging :).

EDIT:
- https://github.com/NixOS/nixpkgs/blob/222f1ed48694ac8b21a533712b3bf739b26a8051/nixos/modules/services/web-apps/jitsi-meet.nix#L646
- https://github.com/NixOS/nixpkgs/blob/222f1ed48694ac8b21a533712b3bf739b26a8051/nixos/modules/services/web-apps/nextcloud.nix#L1387
- https://github.com/NixOS/nixpkgs/blob/222f1ed48694ac8b21a533712b3bf739b26a8051/nixos/modules/services/web-apps/youtrack.nix#L140
