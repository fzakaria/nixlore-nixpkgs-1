From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripthaus: init at 0.5.1
Date: Sun, 04 Feb 2024 04:49:53 +0000
Message-ID: <286194.r1861268814@nixpkgs.nixlore.dev>
In-Reply-To: <286194@nixpkgs.nixlore.dev>
References: <286194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286194#pullrequestreview-1861268814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! One thing I would say is this is pretty different from how go packages are normally written, most of the time you should not need to specify the phases explicitly, nor is that usually the fetcher we'd use for GH.

I would suggest using something like `nix-init` to write a more conformant package.
