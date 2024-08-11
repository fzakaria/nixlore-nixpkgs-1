From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sun, 11 Aug 2024 23:49:08 +0000
Message-ID: <333685.r2231915403@nixpkgs.nixlore.dev>
In-Reply-To: <333685@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#pullrequestreview-2231915403
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

End users could use `pkgs.emptyDirectory` or something instead of `null`, but sure this works.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
