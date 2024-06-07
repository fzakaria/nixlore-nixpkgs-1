From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu: do not use native Wayland even when NIXOS_OZONE_WL is set
Date: Fri, 07 Jun 2024 19:09:26 +0000
Message-ID: <318039.c2155374764@nixpkgs.nixlore.dev>
In-Reply-To: <318039@nixpkgs.nixlore.dev>
References: <318039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318039#issuecomment-2155374764
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you meant `NIXOS_OZONE_WL` in the commit / PR message, also I'd double-check that there's no extra newlines in the middle of the multilne expr

Oops, brain not working :sweat_smile: I think for the multiline thing I would just make a let-in with an `optionalString` set to always be false to make things more flexible and easier to test
