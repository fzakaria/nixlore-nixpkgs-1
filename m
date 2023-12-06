From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Wed, 06 Dec 2023 09:50:00 +0000
Message-ID: <272092.c1842538821@nixpkgs.nixlore.dev>
In-Reply-To: <272092@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#issuecomment-1842538821
X-GitHub-Login: UARTman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the recommended way of actually using this library with firefox? Is it different than described in the project's readme, or is there a way to do it via Nix entirely?

I know for certain that using it as described in the readme (`LD_PRELOAD=/nix/store/990wrh4f1ck0baiv6a0l93pc0wqmsl1a-gtkclipblock-0.2.2/lib/libgtkclipblock.so GTKCLIPBLOCK_HOOK=1 firefox`) does work and fixes the problem. The only way I can come up with to do it via nix entirely involves modifying Firefox or creating a wrapper package. I don't know if that is warranted (this is a hack, after all) or in scope (should probably go into separate PR) and also don't quite feel up to messing with firefox yet.
