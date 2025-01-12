From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager-qt: yubikey doesn't detected with error
Date: Sun, 12 Jan 2025 06:57:40 +0000
Message-ID: <353582.c2585614163@nixpkgs.nixlore.dev>
In-Reply-To: <353582@nixpkgs.nixlore.dev>
References: <353582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353582#issuecomment-2585614163
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth marking it as insecure instead. Users trust their yubikeys, and any software that interacts with them should be kept up-to-date. This has been deprecated by `yubioath-flutter`, and therefore shouldn't be used anymore.
