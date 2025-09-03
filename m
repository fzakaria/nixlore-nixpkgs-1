From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yubikey-manager: init
Date: Wed, 03 Sep 2025 14:41:14 +0000
Message-ID: <425142.c3249553802@nixpkgs.nixlore.dev>
In-Reply-To: <425142@nixpkgs.nixlore.dev>
References: <425142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425142#issuecomment-3249553802
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it should be more general "yubikey" module and also include other packages like yubico-piv-tool. I'm trying to use the piv tool and need the udev rules as well.

I agree that this seems a bit small to be its own standalone module, but I don't have time to put together a broader yubikey module at the moment.  If anyone else wants to pick up this work and/or take over this PR, please feel free.
