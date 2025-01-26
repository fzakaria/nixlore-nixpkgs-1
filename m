From: "coffeeispower" <coffeeispower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Sun, 26 Jan 2025 02:06:17 +0000
Message-ID: <375311.c2614173948@nixpkgs.nixlore.dev>
In-Reply-To: <375311@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#issuecomment-2614173948
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the naive question, but are `web/{modules,themes,profiles}/contrib` included in the calculation of the vendor hash Nix uses to ensure the build is reproducible?
> 
> Edit: Maybe they don't need to be, if the modules are installed into `vendor` as well as those directories?

Yes they are included
