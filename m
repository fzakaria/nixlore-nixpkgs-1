From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: mark broken on darwin
Date: Mon, 15 Apr 2024 01:51:45 +0000
Message-ID: <303974.c2054302587@nixpkgs.nixlore.dev>
In-Reply-To: <303974@nixpkgs.nixlore.dev>
References: <303974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303974#issuecomment-2054302587
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh cool, in that case I made it check if it is available on the host platform (the one being built for) and if not, omit it.

Thanks! FYI: I work on `diffoscope` upstream, so feel free to ping me if I can help with something not related to nix packaging; unfortunately, I don't have a working nix setup atm, but I'm still happy to help when I can :)
