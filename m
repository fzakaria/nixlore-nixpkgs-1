From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Mon, 20 Oct 2025 23:40:36 +0000
Message-ID: <423931.c3424127979@nixpkgs.nixlore.dev>
In-Reply-To: <423931@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#issuecomment-3424127979
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> it was already working for me on Hyprland with with the home-manager module

Interesting -- I'll need to look again, I only use the hm module on Darwin, but I don't see why it would work through HM; I would expect Wayland to fail there as well due to the lack of capabilities etc.

As to only applying the wrapper on Wayland -- that was just because they're only required on Wayland. Figured X11 users might not want the small incremental security cost of an extra capabilities-enabled binary on their system if it didn't give them any extra functionality.
