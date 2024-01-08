From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Mon, 08 Jan 2024 01:22:05 +0000
Message-ID: <277571.c1880270022@nixpkgs.nixlore.dev>
In-Reply-To: <277571@nixpkgs.nixlore.dev>
References: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571#issuecomment-1880270022
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, is `nix profile` actually less broken? Not sure, never looked at it. 

For complicated reasons the docs are written as if `nix-env -i` has been a good idea in the last … ten years? `nix-env -iA` (and presumably `nix profile`) is a bit better but still not without catches.  I would recommend a single Nix expression using `buildEnv`, and `nix-env --set` to set the declaratively defined environment as the entirety of the profile.
