From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: wait until service is ready
Date: Wed, 25 Sep 2024 22:19:07 +0000
Message-ID: <344246.r2329630208@nixpkgs.nixlore.dev>
In-Reply-To: <344246@nixpkgs.nixlore.dev>
References: <344246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344246#pullrequestreview-2329630208
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Previously I set `systemd.services.scrutiny.startLimitBurst = 15;` to fix this for myself, but this also works.

Reviewed-by: MinerSebas <MinerSebas@users.noreply.github.com>
