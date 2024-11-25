From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] sydbox: 2.2.0 -> 3.28.3
Date: Mon, 25 Nov 2024 11:51:59 +0000
Message-ID: <358071.c2497802955@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071#issuecomment-2497802955
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is a major version update, I believe that we should still include it in 24.11, considering that version 2.2.0 has been out of date for a while. Nothing in nixpkgs itself depends directly on sydbox, so this should not break anything.

Keeping the older release in 24.11 will produce far more headaches for users than updating to a recent version.
