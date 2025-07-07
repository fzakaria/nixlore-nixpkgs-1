From: "Izder456" <Izder456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Mon, 07 Jul 2025 20:28:07 +0000
Message-ID: <420636.c3046431247@nixpkgs.nixlore.dev>
In-Reply-To: <420636@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#issuecomment-3046431247
X-GitHub-Login: Izder456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, Izder. No, it doesn't fail, just hangs for God knows how long without even starting. But thx for the hint

What could be the issue here? Even in [`dee251e` (#420636)](https://github.com/NixOS/nixpkgs/pull/420636/commits/dee251e57941cfa92259cd9e620672b2153a5add), it still hangs on x86_64 darwin: 

https://github.com/NixOS/nixpkgs/pull/420636/checks?check_run_id=45089749271

Though, strangely, it skips aarch64 darwin.
