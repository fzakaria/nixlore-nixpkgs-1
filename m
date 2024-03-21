From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 20:25:46 +0000
Message-ID: <297741.c2013663814@nixpkgs.nixlore.dev>
In-Reply-To: <297741@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#issuecomment-2013663814
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you forgot to add this package to all-packages.nix like `mold`, and `sold-wrapper` like `mold-wrapped`
> 
> And referring to `mold` this package should be located at pkgs/development/tools/sold

That isn't necessary as it's added in the new by-name tree.
