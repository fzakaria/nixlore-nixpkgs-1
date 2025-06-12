From: "tedsteen" <tedsteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: degraded pool is actually imported but will still do 60 retries
Date: Thu, 12 Jun 2025 19:22:30 +0000
Message-ID: <413060.c2967905556@nixpkgs.nixlore.dev>
In-Reply-To: <413060@nixpkgs.nixlore.dev>
References: <413060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413060#issuecomment-2967905556
X-GitHub-Login: tedsteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a drive comes online during these checks, will ZFS switch to ONLINE?

Not sure, in my case the disk is online but the pool is degraded (because of a corrupt disk). And there is no getting back from that.

Basically a degraded pool is still usable, and not recoverable in my case, so there is no need to retry for a long time. Even if there is a case where it could recover is it worth to wait for it to recover before boot? (Genuine question I don't know)
