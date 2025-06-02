From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SwayNotificationCenter: does not expose `notify-send`
Date: Mon, 02 Jun 2025 23:15:17 +0000
Message-ID: <413384.c2932832388@nixpkgs.nixlore.dev>
In-Reply-To: <413384@nixpkgs.nixlore.dev>
References: <413384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413384#issuecomment-2932832388
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how `systemPackages` works, which is similar to nix-shell. You get only what you asked for, the application can see libnotify, but it's isolated for you to use the version/fork you need/like.
