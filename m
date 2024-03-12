From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 12 Mar 2024 03:00:42 +0000
Message-ID: <294641.c1989942177@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-1989942177
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to divide it into two module: `programs.sunshine` and `services.sunshine`. Some people(like me) may only want to start it manually form terminal unusually, instaed of a systemd service.
