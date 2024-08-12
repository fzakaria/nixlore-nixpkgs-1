From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL "Clover" Mesa drivers not being picked up by tooling
Date: Mon, 12 Aug 2024 17:54:33 +0000
Message-ID: <334189.c2284602885@nixpkgs.nixlore.dev>
In-Reply-To: <334189@nixpkgs.nixlore.dev>
References: <334189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334189#issuecomment-2284602885
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you enabling the driver?

The driver seemed to be enabled — at least well enough for OpenGL — incidentally by `services.desktopManager.plasma6.enable` at the OS-level.

The wiki did not suggest any other flags or options that might be needed for OpenCL. https://nixos.wiki/wiki/AMD_GPU
