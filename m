From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add --enable-wayland-ime flag to NIXOS_OZONE_WL
Date: Thu, 25 Apr 2024 06:19:55 +0000
Message-ID: <306310.r2021617829@nixpkgs.nixlore.dev>
In-Reply-To: <306310@nixpkgs.nixlore.dev>
References: <306310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306310#pullrequestreview-2021617829
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly... I prefer #294601's approach better where we unify what `NIXOS_OZONE_WL` does across all apps, including `--enable-wayland-ime`. This is okay as a stop-gap measure though

Also for future reference, perhaps the title and the description can be revised to reflect that no option has been added, and the PR is merely adding an additional flag
