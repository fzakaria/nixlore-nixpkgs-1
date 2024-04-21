From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 21 Apr 2024 23:54:26 +0000
Message-ID: <276919.c2068270715@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#issuecomment-2068270715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it it would be cool if you could also add a dns test for nixos/tests/networking/networkmanager.nix that checks if this is working (if there isn't already one)

I'm not familiar with NetworkManager, but I think it doesn't use dhcpcd at all. At least, in the test you mentioned it's being explicitly disabled.
