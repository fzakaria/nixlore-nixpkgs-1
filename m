From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 00:39:26 +0000
Message-ID: <367113.c2558690445@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2558690445
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen `runtimeInputs` mentioned anywhere except [`writeShellApplication`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication). A quick `rg` through Nixpkgs reveals its only usages are in that context.

I'm happy to be proven wrong, but I don't see special handling of it in stdenv.
