From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sun, 27 Apr 2025 22:48:49 +0000
Message-ID: <329496.c2833676846@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2833676846
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `seatd` is weird to me

I could have sworn that was enabled at some point in my testing... But yeah that is usually required to boot into wayland desktops. Not sure why that wouldn't have just been enabled by default, I don't remember seeing that in the other displayManager's configs.
