From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: sync pname to top-level package name
Date: Sat, 10 May 2025 19:44:48 +0000
Message-ID: <405891.c2869128454@nixpkgs.nixlore.dev>
In-Reply-To: <405891@nixpkgs.nixlore.dev>
References: <405891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405891#issuecomment-2869128454
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this won't change anything when you're using attribute paths, but I believe it will change the effect of `nix-env -i godot` or `nix-env -i godot4`.  I think it will also break `nix-env -u` if you've previously installed it with `nix-env -i godot4`, but I'm not 100% sure about that.  It's been a while since I've used `nix-env`.
