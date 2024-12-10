From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 38.105.2 -> 39.42.4
Date: Tue, 10 Dec 2024 17:06:15 +0000
Message-ID: <361090.rc1878489894@nixpkgs.nixlore.dev>
In-Reply-To: <361090.r2493003514@nixpkgs.nixlore.dev>
References: <361090@nixpkgs.nixlore.dev> <361090.r2493003514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361090#discussion_r1878489894
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/renovate.nix b/nixos/tests/renovate.nix

`systemctl(1)` states the following:

> **--wait**
> When used with start or restart, synchronously wait for started units to terminate again. This option may not be combined with --no-block. Note that this will wait forever if any given unit never terminates (by itself or by getting stopped explicitly); particularly services which use "RemainAfterExit=yes".

This tells me that it *should* wait for the service to finish (terminate).
