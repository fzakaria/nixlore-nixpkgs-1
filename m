From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation: Writable bindMounts on nixos-containers using user namespacing are not writable.
Date: Sun, 22 Jun 2025 16:55:23 +0000
Message-ID: <419007.c2994320632@nixpkgs.nixlore.dev>
In-Reply-To: <419007@nixpkgs.nixlore.dev>
References: <419007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419007#issuecomment-2994320632
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we still miss an option to specify mount option, see #329530 and workaround in https://github.com/NixOS/nixpkgs/issues/329530#issuecomment-2513815925 (use `mountPoint` option and add an `:idmap` suffix to its value).
