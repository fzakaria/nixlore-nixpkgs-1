From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: stop depending on gnome-settings-daemon at runtime
Date: Thu, 10 Oct 2024 14:50:45 +0000
Message-ID: <347739.c2405337511@nixpkgs.nixlore.dev>
In-Reply-To: <347739@nixpkgs.nixlore.dev>
References: <347739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347739#issuecomment-2405337511
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actual closure size differences from this PR relative to actual desktop environments that use xdg-desktop-portal-gtk (since closure size difference of a portal implementation itself is useless for comparison without context of the system it will be on):

Plasma6: -74.46 MiB
Pantheon: -0.05 MiB
Budgie: -171.68 MiB
Sway (no greeter and no applications added, which would almost certainly reduce this in the average system): -270.55 MiB
