From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Fri, 29 Mar 2024 00:42:58 +0000
Message-ID: <292472.rc1543904457@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.b1fd84f6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1543904457
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix

hm. would this catch a recurrence of https://github.com/NixOS/nixpkgs/issues/283717? (iirc it was that there were absolutely absurdly wrong dependency declarations on NM.service)
