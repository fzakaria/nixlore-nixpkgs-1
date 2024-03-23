From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ch341eeprom: init at 0-unstable-2021-01-05
Date: Sat, 23 Mar 2024 15:10:15 +0000
Message-ID: <295963.c2016520526@nixpkgs.nixlore.dev>
In-Reply-To: <295963@nixpkgs.nixlore.dev>
References: <295963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295963#issuecomment-2016520526
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why are you disabling optimizations?

This is by mistake. Removed `CFLAGS` patch. 
Switched to using `makeFlags` as suggested.
