From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nlohmann_json` not included in include directories when generating `compile_commands.json`
Date: Wed, 29 May 2024 14:12:19 +0000
Message-ID: <315641.c2137519755@nixpkgs.nixlore.dev>
In-Reply-To: <315641@nixpkgs.nixlore.dev>
References: <315641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315641#issuecomment-2137519755
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a bit hard to tell who the maintainer/s of the package is as none is listed in the source

Indeed, that should be fixed.

Especially since `nix` itself depends on it:

https://github.com/NixOS/nix/blob/5786e1ae7c300b3c7434e7df99b41f180dc42e37/src/nix/main.cc#L24
