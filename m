From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich should not check for new versions
Date: Sun, 30 Aug 2026 05:09:02 +0000
Message-ID: <352230.c5466847881@nixpkgs.nixlore.dev>
In-Reply-To: <352230@nixpkgs.nixlore.dev>
References: <352230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352230#issuecomment-5466847881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something, but on NixOS 26.05 [`newVersionCheck` is set to `false` by default](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/web-apps/immich.nix#L179).

That requires you to use the declarative config.
