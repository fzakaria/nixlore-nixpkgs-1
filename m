From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 08 Apr 2024 04:03:34 +0000
Message-ID: <284010.c2041821044@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2041821044
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey sorry for this newbie comment. I'm pretty new to nixos, how can I add this to my home manager flake? I spent an hour or so trying to figure it out and read a bunch online, can someone give some pointers? I want to try and test/use zed-editor on my machine.

If you just want to try it, you can run `nix run github:NixOS/nixpkgs/pull/284010/head#zed-editor`

If you want to add it to your configuration, add `github:NixOS/nixpkgs/pull/284010/head` as an input, make sure `inputs` are passed in `extraSpecialArgs` and add it to `home.packages` with `inputs.INPUTNAME.legacyPackages.${pkgs.system}.zed-editor`
