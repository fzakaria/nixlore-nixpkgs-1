From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Mon, 15 Jul 2024 16:49:02 +0000
Message-ID: <318925.c2228956027@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2228956027
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix

So to clarify, we can add propagatedBuildInputs into these now? or do we just put them in the normal dependencies key and it figures out whats a library and whats a plugin?
