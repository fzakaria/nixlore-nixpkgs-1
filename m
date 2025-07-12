From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.llhttp: fix build
Date: Sat, 12 Jul 2025 08:34:28 +0000
Message-ID: <424520.c3064946031@nixpkgs.nixlore.dev>
In-Reply-To: <424520@nixpkgs.nixlore.dev>
References: <424520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424520#issuecomment-3064946031
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's an opt-in feature, not a opt-out one, and will not happen if you don't override it. There also seem to be [some instances](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F%5C%3F+stdenv.hostPlatform.isStatic%2F&type=code).

I already explained that it would be mainly a hatch to reduce the quality of downstream packages. Just because other packages expose it isn't a reason to do it everywhere.
