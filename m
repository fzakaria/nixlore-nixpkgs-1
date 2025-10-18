From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: 1.0.4 -> 1.0.5
Date: Sat, 18 Oct 2025 11:55:14 +0000
Message-ID: <404723.rc2442304339@nixpkgs.nixlore.dev>
In-Reply-To: <404723.rc2441586799@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev> <404723.rc2441586799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723#discussion_r2442304339
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix

Interesting, though do we really need to add these global include statements? As far as I remember, the last time I compiled fritzing the includes for the libraries were already handled in the build pro files. Also the Linux build did work, so I am not really sure if we need all of this (at least on the Linux build side).
The qt5 compat line was probably the culprit.
