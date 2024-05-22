From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Wed, 22 May 2024 07:59:13 +0000
Message-ID: <313440.c2124121406@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2124121406
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth mentioning explicit sync makes Firefox (and derivatives like Librewolf) crash on startup, in the meantime one would either not use this beta driver, or temporarily run Firefox through Xwayland by setting `MOZ_ENABLE_WAYLAND=0`.
