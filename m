From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkhunter: init at 1.4.6
Date: Fri, 12 Jul 2024 14:01:16 +0000
Message-ID: <289850.c2225652195@nixpkgs.nixlore.dev>
In-Reply-To: <289850@nixpkgs.nixlore.dev>
References: <289850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289850#issuecomment-2225652195
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is the sense to still have `$out/etc`?

Packages can only install files into their outputs, $out in this case.

> How can we make it to read from `/etc` instead of `/nix/store/.../etc`)?

Check the code and see if there's some buildtime flag to set, or you'll have to patch it.
