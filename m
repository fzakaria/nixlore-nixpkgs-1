From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Tue, 08 Oct 2024 20:15:06 +0000
Message-ID: <323083.c2400739790@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-2400739790
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this, I think more consensus would be really cool here. Almost every other aliased language-specific package points to the latest version, and for a repository like nixpkgs where everything is ideally kept bleeding-edge, it makes sense.

Lua is the one of (if not the only) language that isn't following this logic, and I believe its confusing for both developers who expect modern lua as they work, and packagers who bring it modern lua packages. Realistically if a package requires an older lua, it should be provided into their attributes either as `lua52` or `lua = lua52`.
