From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.clevis.devices.<name>.secretFile` leaks the secret into nix store
Date: Sat, 17 Aug 2024 06:34:15 +0000
Message-ID: <335105.c2294692084@nixpkgs.nixlore.dev>
In-Reply-To: <335105@nixpkgs.nixlore.dev>
References: <335105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335105#issuecomment-2294692084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should set `boot.initrd.clevis.devices.foobar.secretFile = "/path/to/file"` (note the quotes) in order not to put it in the Nix store.
