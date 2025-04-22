From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Tue, 22 Apr 2025 15:50:17 +0000
Message-ID: <399714.c2821762987@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2821762987
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran git bisect and it returned [102f4b0](https://github.com/NixOS/nixpkgs/commit/102f4b0e09a3e4bd68046253ca058d2c229bb6ec) as the first bad commit (belongs to PR [#390052](https://github.com/NixOS/nixpkgs/pull/390052)).

Unfortunately reverting expat version to 2.6.4 on top of the master's current tip did not fix wine for me, so the bisect result might be wrong, or there's something else at play.
