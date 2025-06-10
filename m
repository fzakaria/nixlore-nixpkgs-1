From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.*.ghcWithPackages: broken on macOS
Date: Tue, 10 Jun 2025 16:26:53 +0000
Message-ID: <415436.c2959921403@nixpkgs.nixlore.dev>
In-Reply-To: <415436@nixpkgs.nixlore.dev>
References: <415436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415436#issuecomment-2959921403
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good place we could put `passthru.tests` attributes for this helper?

EDIT: Yes, under `pkgs/test/haskell`.
