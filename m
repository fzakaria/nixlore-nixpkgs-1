From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix postInstall substitutions
Date: Sat, 01 Feb 2025 13:13:04 +0000
Message-ID: <371051.c2628948975@nixpkgs.nixlore.dev>
In-Reply-To: <371051@nixpkgs.nixlore.dev>
References: <371051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371051#issuecomment-2628948975
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using `virtualisation.lxc.enable` to install lxc? Based on above, it seems not. This package isn’t supported in a nix-shell only.
