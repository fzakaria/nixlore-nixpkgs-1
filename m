From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Wed, 18 Sep 2024 13:13:39 +0000
Message-ID: <342529.c2358438965@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2358438965
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I learned that the nix-community Hydra has been [building this branch](https://hydra.nix-community.org/jobset/nixpkgs/unfree#tabs-configuration) and is e.g. [redistributing Aseprite](https://hydra.nix-community.org/build/899731), which is marked as `lib.licenses.unfree` and is [expressly not redistributable](https://www.aseprite.org/faq/#can-i-redistribute-aseprite), via Cachix. That’s not good. (Thanks to @Kamillaova for pointing this out.)
