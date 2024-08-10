From: "Green-D-683" <Green-D-683@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: X-Air-Edit
Date: Sat, 10 Aug 2024 02:31:15 +0000
Message-ID: <333580.c2278946633@nixpkgs.nixlore.dev>
In-Reply-To: <333580@nixpkgs.nixlore.dev>
References: <333580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333580#issuecomment-2278946633
X-GitHub-Login: Green-D-683
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon You're listed as a maintainer for other Behringer mixers (x/m32), I'm assuming that the packaging format will be close enough to use your generic.nix packaging file, however, the way that file is setup, I can't see a way to just use it and set myself as the maintainer, it's hardcoded for you as the maintainer. I'd be happy to maintain this application if you're able to help me make the changes necessary to the generic builder to allow for changing of maintainers. I probably could hack something together to make it work, but I'd rather not make such a change with your maintained code without asking, and I'm not sure if such a change would fit the contributing guidelines? Can a generic package have it's maintainer essentially overridden for an inheriting package?
