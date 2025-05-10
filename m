From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 10 May 2025 05:31:40 +0000
Message-ID: <392804.r2830260361@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#pullrequestreview-2830260361
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are some more places in nixpkgs where adjustments are needed, for example tests among other things.

Refer to these Github search queries
- https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22services.xserver.desktopManager.gnome%22&type=code
- https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22services.xserver.displayManager.gdm%22&type=code
