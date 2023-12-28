From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Thu, 28 Dec 2023 23:44:38 +0000
Message-ID: <271067.c1871627837@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1871627837
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur: [this commit](https://github.com/r-vdp/nixpkgs/commit/16a7b0373860ab9c73b8edeff2b43069580ab7e1) introduces a test that fails with the previous implementation and succeeds now, showing the problem with dbus-broker.

I'm sure that there must be other services that would break if their temporary files get wiped during a switch, dbus-broker is just the only one that I encountered the issue with on my own system.
