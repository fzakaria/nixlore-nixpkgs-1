From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Wed, 11 Dec 2024 03:34:37 +0000
Message-ID: <362525.c2533551738@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2533551738
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you've installed some version of steam via nix-env, home-manager or what have you that is not in sync with the rest of NixOS (particularly the graphics driver), that will not work. Fixes for some issues in this are upcoming but even with those fixed, you still wouldn't want to do it.

Use `programs.steam.enable` and install Steam from nowhere else.
