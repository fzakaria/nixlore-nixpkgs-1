From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: remove libjpeg dependency
Date: Mon, 07 Apr 2025 21:46:18 +0000
Message-ID: <396902.c2784703172@nixpkgs.nixlore.dev>
In-Reply-To: <396902@nixpkgs.nixlore.dev>
References: <396902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396902#issuecomment-2784703172
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides, we do have `pkgsCross.mingwW64` (and `.mingw32`), wouldn't a conditional make more sense if it really must be removed?
