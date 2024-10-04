From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hkdf: drop
Date: Fri, 04 Oct 2024 00:57:34 +0000
Message-ID: <330769.c2392583355@nixpkgs.nixlore.dev>
In-Reply-To: <330769@nixpkgs.nixlore.dev>
References: <330769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330769#issuecomment-2392583355
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s new releases of `spake2` and `magic-wormhole` 🎉

Did you want to handle the bumps and dropping `hkdf` in this PR, or would you prefer I do it? The `xbr` optional dependencies of `autobahn` should definitely be able to go.
