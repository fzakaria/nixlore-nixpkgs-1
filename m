From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.94.2 -> 1.95.2
Date: Sun, 24 Nov 2024 22:00:52 +0000
Message-ID: <355918.c2496256111@nixpkgs.nixlore.dev>
In-Reply-To: <355918@nixpkgs.nixlore.dev>
References: <355918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355918#issuecomment-2496256111
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating.
However this PR broke the update script, since the hash is now longer and the update script hardcodes the length of the hash. I would have expected it to print an error message but it just silently didn't update the hashes.
This release also includes a nasty bug that causes VSCodium to crash if you try to open the file menu: https://github.com/VSCodium/vscodium/issues/2082.

I'll try to make a PR to resolve both issues.
