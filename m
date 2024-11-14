From: "LiviaMedeiros" <LiviaMedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Thu, 14 Nov 2024 19:33:48 +0000
Message-ID: <355919.c2477252972@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2477252972
X-GitHub-Login: LiviaMedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does niceness on NixOS work differently than on most Unix systems? The `os.constants.priority.PRIORITY_LOW` is `19`, there should be no numbers higher than that, and setting priority on same or lower level should be fine.

If it's indeed different, what's the returned value of `require('node:os').type()` on NixOS systems?
