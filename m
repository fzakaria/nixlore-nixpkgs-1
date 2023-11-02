From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 10:53:48 +0000
Message-ID: <264331.c1790502071@nixpkgs.nixlore.dev>
In-Reply-To: <264331@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#issuecomment-1790502071
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The nix-daemon.nix uses `unitConfig.RequiresMountsFor = "/nix/store";` , should we do the same for `/gnu/store` ?

Good point. Will update the unit with those.

>  * And more of a general guix usage question, how are channels handled? The package already comes with some channels bundled?

If you meant managing custom Guix channels, this module does not handle Guix channels. You should be able to handle them as [described in the manual](https://guix.gnu.org/en/manual/en/html_node/Channels.html). As for the package, it doesn't bundle any channels.
