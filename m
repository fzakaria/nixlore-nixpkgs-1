From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libe-book: fix cross-compilation
Date: Tue, 24 Jun 2025 07:04:38 +0000
Message-ID: <419393.c2999080921@nixpkgs.nixlore.dev>
In-Reply-To: <419393@nixpkgs.nixlore.dev>
References: <419393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419393#issuecomment-2999080921
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't tell me all this time I could have just used this short command instead of -I and -E 💀

I assume that needs `NIX_PATH` pointing to a Nixpkgs checkout as the main Nixpkgs copy, and then the branches, шncluding the channel-tracking branches if wanted, can be switched as needed.

ETA: this also allows to test fixes to mltiple packages at once.
