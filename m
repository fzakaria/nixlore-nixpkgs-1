From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: move alias to aliases.nix
Date: Thu, 20 Jun 2024 15:37:14 +0000
Message-ID: <318474.c2181000814@nixpkgs.nixlore.dev>
In-Reply-To: <318474@nixpkgs.nixlore.dev>
References: <318474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318474#issuecomment-2181000814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't `aliases.nix` actually used to store deprecation alias and deprecation notice?

Yes and no, some are merely convenience aliases. The question would be whether `nomad` should be used within nixpkgs.

> Perhaps a more sensible approach is to put it in all-packages.nix.

Will that prevent nixpkgs-update from touching it?
