From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Wed, 15 May 2024 08:26:30 +0000
Message-ID: <309075.c2111885498@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2111885498
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we currently need to wait for this PR to be merged upstream, a new version is released upstream, and nixpkgs updates xwayland before we can continue this PR?

My plan is to get this merged and than fetchpatch it into nixpkgs. If I read Olivier correctly we can than remove the patch with the 24.x release.
