From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkmanager: split modemmanager into a separate module
Date: Thu, 19 Dec 2024 23:24:59 +0000
Message-ID: <316824.c2555946574@nixpkgs.nixlore.dev>
In-Reply-To: <316824@nixpkgs.nixlore.dev>
References: <316824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316824#issuecomment-2555946574
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs a release notes entry and nixfmt, LGTM otherwise

done and done. nixos-manual-build CI is showing red, but i don't understand the error and the manual builds fine for me locally with the same command (`nix-build nixos/release.nix -A manual.x86_64-linux`).

>Still not sure about `enableDefaultPlugins` option design, might be better to split it into separate PR so that we can merge this one.

removed the `enableDefaultPlugins` patch for the time being. if someone else has interest in that part i'll let them [resurrect it](https://github.com/uninsane/nixpkgs/commit/266b26d5d6951a472526edd6cda651873be0e16c) (feel free to tag me on that), otherwise seems like it's probably not worth pushing for.
