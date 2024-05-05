From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use systemd notify and watchdog
Date: Sun, 05 May 2024 12:48:56 +0000
Message-ID: <309115.c2094795534@nixpkgs.nixlore.dev>
In-Reply-To: <309115@nixpkgs.nixlore.dev>
References: <309115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309115#issuecomment-2094795534
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set WATCHDOG=1 in the config to make sure the watchdog is explicitly enabled (even though that setting is the default).
