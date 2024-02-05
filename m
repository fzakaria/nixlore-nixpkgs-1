From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 09:18:56 +0000
Message-ID: <285660.c1926536723@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926536723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the xcb problems are x11 related, could you also try running pentablet under a wayland session? I'm running kde on wayland and it works just find, also somehow even without that xcb fix it started under kde x11 session, idk why though, maybe kde sets those variables globally. What DE do you use (just curious)?
