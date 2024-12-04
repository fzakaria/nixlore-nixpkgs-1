From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Wed, 04 Dec 2024 19:04:31 +0000
Message-ID: <350097.c2518328893@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2518328893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I don't know whether `nixos-anywhere` reports eval-time warnings with `--build-on-remote`. If it does (as well as in the default case with a local build) the module's warning should trigger if there aren't users with authorized keys in the configuration.

This doesn't work if you run `nixos-anywhere` against the installer iso. Can we make an exception for that? I can see also see other usecases where people want to add their ssh key after getting access to the installer.
