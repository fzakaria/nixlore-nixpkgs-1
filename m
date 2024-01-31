From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_squeak_5.3-19459_=E2=86=92_6.0-22148?=
Date: Wed, 31 Jan 2024 18:26:16 +0000
Message-ID: <282414.c1919690844@nixpkgs.nixlore.dev>
In-Reply-To: <282414@nixpkgs.nixlore.dev>
References: <282414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282414#issuecomment-1919690844
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 This is error on building opensmalltalk vm 202312181441. As the maintainer of the `opensmalltalk-vm` package you might consider to take a look.

`squeak` builds opensmalltalk vm itself, but it really should use `opensmalltalk-vm` package instead.
