From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: drop and replace with alias to pkgs.tailwindcss
Date: Sat, 01 Feb 2025 10:54:38 +0000
Message-ID: <364323.c2628902991@nixpkgs.nixlore.dev>
In-Reply-To: <364323@nixpkgs.nixlore.dev>
References: <364323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364323#issuecomment-2628902991
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the difference between the versions is the naming of the main executable, so the newer is not a direct replacement. The haskell package was broken as a result: <https://hydra.nixos.org/build/287389290>.
