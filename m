From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 20:15:24 +0000
Message-ID: <297741.r1953325433@nixpkgs.nixlore.dev>
In-Reply-To: <297741@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#pullrequestreview-1953325433
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you forgot to add this package to all-packages.nix like `mold`, and `sold-wrapper` like `mold-wrapped`

And referring to `mold` this package should be located at pkgs/development/tools/sold
