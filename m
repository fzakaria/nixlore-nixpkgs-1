From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 03:59:34 +0000
Message-ID: <352502.c2448967346@nixpkgs.nixlore.dev>
In-Reply-To: <352502@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#issuecomment-2448967346
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should really be a separate package because `transmission_4` is already a working package for the CLI Transmission on macOS. The frontends are in separate packages and this one should be too, even if it’s binary‐only.
