From: "rehmano" <rehmano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt-launcher: RS3 crashes on loading window
Date: Thu, 26 Jun 2025 17:35:51 +0000
Message-ID: <420049.c3009245208@nixpkgs.nixlore.dev>
In-Reply-To: <420049@nixpkgs.nixlore.dev>
References: <420049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420049#issuecomment-3009245208
X-GitHub-Login: rehmano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built the changes there and still seems to be crashing on `loading application resources`. 

Pulled in latest master, flipped the `rs3` flag to true by default (not sure how to override feature flags via nix cli) and built with `NIXPKGS_ALLOW_INSECURE=1 nix-build -A bolt-launcher --impure`. Tested with `./result/bin/bolt-launcher`.
