From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: check validity of config file
Date: Mon, 12 Feb 2024 21:49:25 +0000
Message-ID: <287299.c1939646337@nixpkgs.nixlore.dev>
In-Reply-To: <287299@nixpkgs.nixlore.dev>
References: <287299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287299#issuecomment-1939646337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test is now fixed. I've added an option to control the config check which gets disabled when include is used.
