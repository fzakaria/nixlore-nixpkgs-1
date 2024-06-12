From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: rename package to fit godot3
Date: Wed, 12 Jun 2024 15:13:44 +0000
Message-ID: <318609.c2163295384@nixpkgs.nixlore.dev>
In-Reply-To: <318609@nixpkgs.nixlore.dev>
References: <318609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318609#issuecomment-2163295384
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming uses underscores in all examples, and the only counterexample I've seen so far is `electron` (which probably should use underscores too...). Also, scripts like `nixpkgs-update` rely on the convention of underscores to prevent updating past the specified version in the attrname.

In any case, I don't see a reason to break that convention here.
