From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Thu, 07 Dec 2023 14:55:45 +0000
Message-ID: <272169.c1845493189@nixpkgs.nixlore.dev>
In-Reply-To: <272169@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#issuecomment-1845493189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not add a warning or an assert failure for now and remove the whole code in 24.11?

That would be here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L431-L452
