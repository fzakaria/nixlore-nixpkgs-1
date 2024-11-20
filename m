From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Wed, 20 Nov 2024 02:38:45 +0000
Message-ID: <355486.c2487221325@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2487221325
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `xcode-select` to restore your Xcode or command-line tool setup. I assume it got wiped out on the OS upgrade.
