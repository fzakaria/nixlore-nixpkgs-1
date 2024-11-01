From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 18:55:49 +0000
Message-ID: <352749.c2452421784@nixpkgs.nixlore.dev>
In-Reply-To: <352749@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#issuecomment-2452421784
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with `nix-build` and `nom build` in my local nixpkgs on NixOS, I'm also using Lix from nixpkgs that is a few days behind nixos-unstable. Works an master, fails on this PR.

Edit: After looking at the flutter PR that broke this package, I assume this fix is good but just to be sure I'm building it (also a webkitgtk rebuild is needed).
