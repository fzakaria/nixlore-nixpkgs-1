From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Mon, 16 Jun 2025 12:19:19 +0000
Message-ID: <411781.c2976441165@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2976441165
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7
Since enabling COSMIC sets the required XDG options, I suggest commenting out all XDG-related options in your config for now. Also, make sure that no environment variable such as NIXOS_XDG_OPEN_USE_PORTAL is set, and that XDG_CURRENT_DESKTOP is set to COSMIC.

Edit: typo
