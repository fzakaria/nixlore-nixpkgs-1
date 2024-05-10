From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: fix incorrect hash
Date: Fri, 10 May 2024 06:55:06 +0000
Message-ID: <310416.r2049385630@nixpkgs.nixlore.dev>
In-Reply-To: <310416@nixpkgs.nixlore.dev>
References: <310416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310416#pullrequestreview-2049385630
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like the hash is still wrong...? Maybe Gradle isn't reproducible enough to produce a FOD
```
error: hash mismatch in fixed-output derivation '/nix/store/d4xkbcflm2clw4nl4ix60c4lhka5hz9x-frostwire-desktop-deps-6.6.7-build-529.drv':
         specified: sha256-T3XYnTboPzq2KoR6H4yZj0ZrTZImptz7XhzfyIOlP/E=
            got:    sha256-Okx9AciWQlz7vTU+BGlKggBJ85gljuXkfJbM0bxTAjk=
```
