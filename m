From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.distorm3
Date: Fri, 19 Jul 2024 06:49:49 +0000
Message-ID: <328346.c2238482066@nixpkgs.nixlore.dev>
In-Reply-To: <328346@nixpkgs.nixlore.dev>
References: <328346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328346#issuecomment-2238482066
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't see any mention of distorm3 in https://github.com/NixOS/nixpkgs/pull/325968. Anyway the reason is here: 

https://github.com/NixOS/nixpkgs/blob/7007e50ce479626f45d65f0de2f22be18c40ea90/pkgs/development/python-modules/distorm3/default.nix#L17

Upstream seems dead for 3 years though
