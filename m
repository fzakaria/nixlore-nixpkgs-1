From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Wed, 21 May 2025 07:20:18 +0000
Message-ID: <407056.c2896874028@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2896874028
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin I've cherry-picked updates to sdl2-compat and sdl3, applied them on commits before https://github.com/NixOS/nixpkgs/commit/a9245b8f22bb81675d374aed93736930f5109503 and `q2pro` was working fine.

I just retried building and running on staging-next (sdl2-compat 2.32.56) and it's still failing to launch.

I don't think the issue is due to any change in sdl2-compat directly.
