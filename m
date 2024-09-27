From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Fri, 27 Sep 2024 04:47:50 +0000
Message-ID: <343326.c2378392640@nixpkgs.nixlore.dev>
In-Reply-To: <343326@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#issuecomment-2378392640
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your first contribution!

It's a general consensus on `nixpkgs` to no longer add packages to `nodePackages`, and instead prefer to add them as standalone packages: https://github.com/NixOS/nixpkgs/issues/229475
I thinks this should be better communicated....

`angular/language-server` is packaged with yarn, I assume you could use the newly added yarn-specific hooks to package it: https://nixos.org/manual/nixpkgs/unstable/#javascript-yarn
