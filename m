From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Fri, 05 Apr 2024 19:27:58 +0000
Message-ID: <299309.c2040501519@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2040501519
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make life simple on yourself, I would just deprecate the config option and show the user where to find the new one. You can use `lib.mkRemovedModuleOption` for this: https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L1091
