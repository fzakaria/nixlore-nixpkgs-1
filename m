From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] hyprland: 0.40.0-unstable-2024-05-12 -> 0.40.0-unstable-2024-05-05, hyprwayland-scanner: 0.3.8 -> 0.3.4
Date: Wed, 29 May 2024 06:32:21 +0000
Message-ID: <314522.c2136639489@nixpkgs.nixlore.dev>
In-Reply-To: <314522@nixpkgs.nixlore.dev>
References: <314522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314522#issuecomment-2136639489
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build hyprland hyprland.passthru.tests hyprwayland-scanner hyprwayland-scanner.passthru.tests
