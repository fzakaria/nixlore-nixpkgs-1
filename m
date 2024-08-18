From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal
Date: Sun, 18 Aug 2024 23:43:43 +0000
Message-ID: <335612.c2295437615@nixpkgs.nixlore.dev>
In-Reply-To: <335612@nixpkgs.nixlore.dev>
References: <335612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335612#issuecomment-2295437615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can't repro, even with rebuilding.
Could be a flaky test.
Try building the package (not the config) on `master` directly to rule out config issues.
