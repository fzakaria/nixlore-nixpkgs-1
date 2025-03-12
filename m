From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: init at 0.6.6
Date: Wed, 12 Mar 2025 23:53:57 +0000
Message-ID: <388519.c2719374655@nixpkgs.nixlore.dev>
In-Reply-To: <388519@nixpkgs.nixlore.dev>
References: <388519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388519#issuecomment-2719374655
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last final tweak to ensure that we continue to depend on `pkgs.uv` instead of `python3Packages.uv`.
The derivation hash doesn't change, as both share the same `src`, which is the only thing needed for `built-by-uv` (and the change occurs in `passthru`).
