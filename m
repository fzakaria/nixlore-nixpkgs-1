From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: opening links does't work for Firefox in Wayland.
Date: Wed, 31 Jul 2024 07:00:02 +0000
Message-ID: <330916.c2259812316@nixpkgs.nixlore.dev>
In-Reply-To: <330916@nixpkgs.nixlore.dev>
References: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2259812316
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce. Do you have XDG configured properly? (e.g. `xdg-utils` is installed/`xdg-open` exists, XDG portal is set correctly, etc.)

EDIT: Here's a working example on my machine: https://youtu.be/0rf_Hq3WDKw
