From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcd: 0.23.4 -> 0.24.0
Date: Fri, 26 Jan 2024 10:05:30 +0000
Message-ID: <277902.c1911787877@nixpkgs.nixlore.dev>
In-Reply-To: <277902@nixpkgs.nixlore.dev>
References: <277902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277902#issuecomment-1911787877
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak can you add the backport label to backport this? With https://delvingbitcoin.org/t/disclosure-btcd-consensus-bugs-due-to-usage-of-signed-transaction-version/455 disclosed, you might run into problems when running btcd 0.23.4 (on NixOS 23.11). Thanks!
