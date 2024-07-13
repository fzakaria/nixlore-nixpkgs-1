From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: fan out the cache during check phase
Date: Sat, 13 Jul 2024 18:46:15 +0000
Message-ID: <318001.c2227044230@nixpkgs.nixlore.dev>
In-Reply-To: <318001@nixpkgs.nixlore.dev>
References: <318001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318001#issuecomment-2227044230
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I merged https://github.com/tinygrad/tinygrad/pull/5388 upstream, which should help with this. Some of the tests weren't thread-safe but they all should be now. Testing on a 64 core system, I no longer run into issues with database locking.
