From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: 1.0.4 -> 1.0.5
Date: Sat, 18 Oct 2025 12:14:08 +0000
Message-ID: <404723.rc2442368418@nixpkgs.nixlore.dev>
In-Reply-To: <404723.rc2441586799@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev> <404723.rc2441586799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723#discussion_r2442368418
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix

In case you get confused by the diff, the only line added is the qt5compat line.  It's not about adding many include lines, but simply tell the compiler where to find the framework.
