From: "sjdrc" <sjdrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Tue, 04 Jun 2024 17:45:42 +0000
Message-ID: <317040.c2148082661@nixpkgs.nixlore.dev>
In-Reply-To: <317040@nixpkgs.nixlore.dev>
References: <317040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317040#issuecomment-2148082661
X-GitHub-Login: sjdrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pinning to the older release tag works, so probably an issue with latest hyprland?
`hyprland.url = "github:hyprwm/Hyprland?ref=v0.39.1";`
