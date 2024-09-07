From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:04:01 +0000
Message-ID: <331150.c2335000487@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335000487
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Perhaps this is something we can even do on our end in the wrapper script?

Unless if we make a custom script to do that on our side (and that every other distro packaging it would also need to replicate) there's no way really, makeWrapper isn't for custom logic but just override env vars afaik.

Best we could do is maybe add a patch to the code that makes the configs and data directory be versioned or adds custom code to discard the old config if the version changed. But this would also need to be replicated by everyone else packaging it.
