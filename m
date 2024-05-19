From: "addy419" <addy419@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 19 May 2024 13:56:38 +0000
Message-ID: <310978.c2119247576@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#issuecomment-2119247576
X-GitHub-Login: addy419
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gnome keyring component for setting ssh is moved to gcr https://wiki.archlinux.org/title/GNOME/Keyring#Setup_gcr

Seems like the systemd component is added to gcr https://github.com/NixOS/nixpkgs/blob/4a6b83b05df1a8bd7d99095ec4b4d271f2956b64/pkgs/development/libraries/gcr/default.nix#L85

So starting the service and setting SSH_AUTH_SOCK should do the trick? In theory
