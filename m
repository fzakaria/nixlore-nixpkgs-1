From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: mounts too much
Date: Wed, 09 Jul 2025 14:20:01 +0000
Message-ID: <423790.c3052858268@nixpkgs.nixlore.dev>
In-Reply-To: <423790@nixpkgs.nixlore.dev>
References: <423790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423790#issuecomment-3052858268
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's valid to require some of these to be mounted /before leaving initrd/, they should not be mounted before repart is run, potentially recreating filesystems underneath.
