From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: mark broken on darwin
Date: Fri, 09 May 2025 03:46:42 +0000
Message-ID: <404948.c2865004915@nixpkgs.nixlore.dev>
In-Reply-To: <404948@nixpkgs.nixlore.dev>
References: <404948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404948#issuecomment-2865004915
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is about [the `install_name_tool` failure](https://hydra.nixos.org/build/296088867), I just tracked that down and submitted a fix in #405464 (not reviewed yet).

**Edit**: And then realized that #405305 makes it redundant.
