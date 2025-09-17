From: "almereyda" <almereyda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.clevis.devices.<name>.secretFile` leaks the secret into nix store
Date: Wed, 17 Sep 2025 21:30:46 +0000
Message-ID: <335105.c3304625506@nixpkgs.nixlore.dev>
In-Reply-To: <335105@nixpkgs.nixlore.dev>
References: <335105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335105#issuecomment-3304625506
X-GitHub-Login: almereyda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can setting the parameter be made non-voluntary, either by providing another default or not accepting the empty string?
