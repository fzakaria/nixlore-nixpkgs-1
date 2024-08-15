From: "xarvex" <xarvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers
Date: Thu, 15 Aug 2024 18:10:37 +0000
Message-ID: <334822.c2291881847@nixpkgs.nixlore.dev>
In-Reply-To: <334822@nixpkgs.nixlore.dev>
References: <334822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334822#issuecomment-2291881847
X-GitHub-Login: xarvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it would compile if `spirv-tools` are added into `buildInputs`, but I'm not sure why.

Can confirm with an overlay and overrideAttrs where I simply added `spirv-tools` into `buildInputs`, the package then succeeds to build. Though, looking at the actual [package source](https://github.com/NixOS/nixpkgs/blob/c3aa7b8938b17aebd2deecf7be0636000d62a2b9/pkgs/development/tools/vulkan-validation-layers/default.nix), it doesn't seem like it has been touched in a while, so I am uncertain as to why this has popped up now.
