From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: minor improvements
Date: Thu, 08 May 2025 08:04:56 +0000
Message-ID: <404501.c2862146665@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501#issuecomment-2862146665
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in case someone is using an overlay that changes what `SDL2` is pointing to or something?

Building a nixos configuration will not build the passthru tests of packages that are in use. This means the only way overlays might interfere here is some developer using global overlays. As far as i know, that is quite rare. I don't see much of an issue here.

I do see your point about "making it obvious", however i personally prefer the "concise" version of this PR.
