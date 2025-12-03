From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Suspend not working on Lenovo ThinkPad L510
Date: Wed, 03 Dec 2025 14:20:28 +0000
Message-ID: <409934.c3607098261@nixpkgs.nixlore.dev>
In-Reply-To: <409934@nixpkgs.nixlore.dev>
References: <409934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409934#issuecomment-3607098261
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm experiencing a similar issue on Framework Laptop 12
> 
> Setting `systemd.services.systemd-suspend.serviceConfig.Environment = "SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=0";` seems to have fixed the issue for me

Oh, that is interesting. For me, (after removing my `pm-suspend` workaround), with this, it still does not work, so I think the issue is separate, but it is still interesting to know these things.
