From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 09:14:11 +0000
Message-ID: <286522.c1970716601@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970716601
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend to set `Global theme` to `Breeze` in the plasma settings before upgrading to plasma 6.
This thing `services.xserver.desktopManager.plasma6.enable = true;` is broke my system, I think it is due to incompatible theme settings :(
So, NixOS is amazing and there is no problem with it, because you can always roll back to the previous version and fix any issues.
