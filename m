From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Wed, 27 Mar 2024 04:47:09 +0000
Message-ID: <294641.c2021925166@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2021925166
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to divide it into two module: `programs.sunshine` and `services.sunshine`. Some people(like me) may only want to start it manually form terminal unusually, instaed of a systemd service.

or `programs.sunshine` and `programs.sunshine.autoStart` like https://github.com/NixOS/nixpkgs/blob/0a5801395a69ae214be3faf5fc67e2a866ea4117/nixos/modules/programs/clash-verge.nix#L7
