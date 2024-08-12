From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL "Clover" Mesa drivers not being picked up by tooling
Date: Mon, 12 Aug 2024 18:03:33 +0000
Message-ID: <334189.c2284617529@nixpkgs.nixlore.dev>
In-Reply-To: <334189@nixpkgs.nixlore.dev>
References: <334189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334189#issuecomment-2284617529
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see... after adding `hardware.opengl.extraPackages = [ pkgs.mesa.opencl ];` to my hardware configuration file and rebooting, `clinfo` is functioning!

-----

Why did this *not* work when the very same package was only included with my original `nix-shell` command? What's different about `nixos-rebuild`?
