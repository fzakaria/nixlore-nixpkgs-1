From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Mon, 16 Sep 2024 15:20:45 +0000
Message-ID: <342196.c2353225234@nixpkgs.nixlore.dev>
In-Reply-To: <342196@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#issuecomment-2353225234
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it's Darwin, could it be related to sandboxing in your nix config (see the issue template check list)? If it builds on hydra, I guess it's fine.

Yeah, darwin sandbox support is terrible... I can't enable it in my config due to serialization errors and nixpkgs-review doesn't allow sandbox command on darwin.
