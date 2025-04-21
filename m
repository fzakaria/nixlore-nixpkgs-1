From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Mon, 21 Apr 2025 17:33:44 +0000
Message-ID: <399714.c2819087563@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2819087563
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran git bisect and it returned 102f4b0e09a3e4bd68046253ca058d2c229bb6ec as the first bad commit (belongs to PR #390052).
