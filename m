From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.gvfs: 'pkexec not found' when nautilus uses gvfsd-admin
Date: Wed, 15 Jan 2025 17:51:53 +0000
Message-ID: <373718.c2593586527@nixpkgs.nixlore.dev>
In-Reply-To: <373718@nixpkgs.nixlore.dev>
References: <373718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373718#issuecomment-2593586527
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yippee! `wayland.windowManager.sway.systemd.variables = [ "--all"]` solves the problem :-) and also another one I was having!

Does anyone know why `--all` shouldn't be the default? Is it worth a home manager PR to change it?
