From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: add setup hook and minor fixes
Date: Sat, 08 Mar 2025 21:50:53 +0000
Message-ID: <388079.c2708500176@nixpkgs.nixlore.dev>
In-Reply-To: <388079@nixpkgs.nixlore.dev>
References: <388079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388079#issuecomment-2708500176
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good to me. I wasn't exactly sure ehat the purpose of the setup hook for SDL2 was, and it seemed to work fine without, but we definitely need this if it helps with using sdl2-compat as a replacement for SDL2.
