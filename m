From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Suspend not working on Lenovo ThinkPad L510
Date: Tue, 02 Dec 2025 23:54:45 +0000
Message-ID: <409934.c3604432655@nixpkgs.nixlore.dev>
In-Reply-To: <409934@nixpkgs.nixlore.dev>
References: <409934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409934#issuecomment-3604432655
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a similar issue on Framework Laptop 12

Setting `systemd.services.systemd-suspend.serviceConfig.Environment = "SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=0";` seems to have fixed the issue for me
