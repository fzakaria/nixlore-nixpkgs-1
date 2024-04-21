From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 21 Apr 2024 22:32:58 +0000
Message-ID: <276919.r2013543282@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#pullrequestreview-2013543282
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good to me, but I would prefer if someone more knowledgeable would look over this as well (I was only pinged because I recently started maintaining the networking tests).

While at it it would be cool if you could also add a dns test for `nixos/tests/networking/networkmanager.nix` that checks if this is working (if there isn't already one)
