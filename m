From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modules in `by-name` package directories
Date: Thu, 13 Feb 2025 11:32:05 +0000
Message-ID: <381677.c2656317975@nixpkgs.nixlore.dev>
In-Reply-To: <381677@nixpkgs.nixlore.dev>
References: <381677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381677#issuecomment-2656317975
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`samsung-unified-linux-driver_1_00_36` seems to be unmaintained code that was [added in 2019](https://github.com/NixOS/nixpkgs/commit/728689a336b6d6eb1779b8db723fd53e87273f7b). Should be safe to drop based on https://www.bchemnet.com/suldr/supported.html (CC: @jokogr)
