From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.4.3 -> 0.5.1
Date: Sun, 08 Sep 2024 13:37:50 +0000
Message-ID: <340311.c2336690220@nixpkgs.nixlore.dev>
In-Reply-To: <340311@nixpkgs.nixlore.dev>
References: <340311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340311#issuecomment-2336690220
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex, so I've tested it again. Removed `~/.config/gurk` and started version `0.5.1` again from fresh, which created a QR code, which I then scanned, and it linked successfully. The issue upstream fixed is described in this issue: https://github.com/boxdot/gurk-rs/issues/298
