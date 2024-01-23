From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netclient: fix firewall detection and missing wants
Date: Tue, 23 Jan 2024 10:30:54 +0000
Message-ID: <281151.c1905749420@nixpkgs.nixlore.dev>
In-Reply-To: <281151@nixpkgs.nixlore.dev>
References: <281151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281151#issuecomment-1905749420
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after updating to latest nixos-unstable I got nixpkgs errors about `netclient` not having dependency on `network-online.target`, but having `after` so added to this PR
