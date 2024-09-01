From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Sun, 01 Sep 2024 22:08:38 +0000
Message-ID: <338610.rc1740202279@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1739952716@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1739952716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1740202279
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix

The game runs natively without needing steam at all. The game exe can be downloaded using depot downloader (if you own the game) without the steam client. Repacking it this way has the pro of not needing Wine / Proton. Moreover, installing this way makes the mod support trivial / built in.
