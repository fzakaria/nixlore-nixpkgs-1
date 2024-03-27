From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: `xwayland` is still a dependency with `programs.hyprland.xwayland.enable = false;`
Date: Wed, 27 Mar 2024 11:41:07 +0000
Message-ID: <299433.c2022565162@nixpkgs.nixlore.dev>
In-Reply-To: <299433@nixpkgs.nixlore.dev>
References: <299433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299433#issuecomment-2022565162
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added `programs.xwayland.enable = false;` to be sure (defaults to false) - no change, `xwayland` is still a dependency of wlroots.
