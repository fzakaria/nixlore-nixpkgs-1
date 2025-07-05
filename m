From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Sat, 05 Jul 2025 09:07:47 +0000
Message-ID: <420566.r2989668696@nixpkgs.nixlore.dev>
In-Reply-To: <420566@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#pullrequestreview-2989668696
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly wondered why we still have 0 rebuilds and why nixpkgs-review doesn't build anything.... then I realized that you didn't add the packge to `pkgs/top-level/python-packages.nix`, so it's not available anywhere.

Yet, you checked the boxes for building it on two platforms. How did you even do that, given that you can't access the package at any attrpath, yet?
