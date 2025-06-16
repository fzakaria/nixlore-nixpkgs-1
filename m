From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Mon, 16 Jun 2025 21:51:09 +0000
Message-ID: <411781.c2978269627@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2978269627
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@TornaxO7](https://github.com/TornaxO7) Since enabling COSMIC sets the required XDG options, I suggest commenting out all XDG-related options in your config for now.

Hm... that would hurt because my editor depends on a custom config. I'd avoid that if possible.

> Also, make sure that no environment variable such as NIXOS_XDG_OPEN_USE_PORTAL is set,

aye, it's not set

> and that XDG_RUNTIME_DIR is set to COSMIC.

it's set to `/run/user/1000`
