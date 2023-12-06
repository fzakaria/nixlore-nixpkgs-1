From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 21:50:50 +0000
Message-ID: <272532.c1843746745@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843746745
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `pkgs.writeText` and `pkgs.writeTextDir` (without `+ "/Caddyfile";`) have been broken since #153147, which landed in `22.11`.
