From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager-qt: yubikey doesn't detected with error
Date: Tue, 14 Jan 2025 20:29:41 +0000
Message-ID: <353582.c2591043103@nixpkgs.nixlore.dev>
In-Reply-To: <353582@nixpkgs.nixlore.dev>
References: <353582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353582#issuecomment-2591043103
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worth marking it as insecure instead. Users trust their yubikeys, and any software that interacts with them should be kept up-to-date. This has been deprecated by `yubioath-flutter`, and therefore shouldn't be used anymore.

Good call. Done in https://github.com/NixOS/nixpkgs/pull/372205
