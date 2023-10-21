From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Launcher gog's games won't install
Date: Sat, 21 Oct 2023 08:55:34 +0000
Message-ID: <262299.c1773723445@nixpkgs.nixlore.dev>
In-Reply-To: <262299@nixpkgs.nixlore.dev>
References: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299#issuecomment-1773723445
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it successfully installs, going by that log.  I seem to vaguely recall now having some issues with my GOG library in Heroic 2.9.2, and I eventually removed `~/.config/heroic/gog_store/` (with Heroic closed) and logged in to GOG through Heroic again, and it's been behaving since.  You might try that, otherwise I don't see anything indicating this would be an issue specific to the `nixpkgs` Heroic package, so I think it would be appropriate to go to upstream's support channel, which is [on Discord](https://discord.gg/rHJ2uqdquK).
