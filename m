From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: dont set "plasma" to `services.xserver.displayManager.defaultSession`
Date: Tue, 27 Feb 2024 07:38:37 +0000
Message-ID: <291507.c1965951921@nixpkgs.nixlore.dev>
In-Reply-To: <291507@nixpkgs.nixlore.dev>
References: <291507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291507#issuecomment-1965951921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the issue:

> However, since plasma wayland seems working fine today, maybe we should remove this workaround.

That isn't true. Plasma 5 Wayland is still buggy and not recommendable. Plasma *6* Wayland is in a usable state.
