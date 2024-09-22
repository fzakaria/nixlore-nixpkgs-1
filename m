From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kabeljau (on Darwin)
Date: Sun, 22 Sep 2024 01:05:54 +0000
Message-ID: <343346.c2365397730@nixpkgs.nixlore.dev>
In-Reply-To: <343346@nixpkgs.nixlore.dev>
References: <343346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343346#issuecomment-2365397730
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i guess the justfile can't be modified upstream because it'd be a nix-specific solution

`cairosvg` is cross-platform so it would work everywhere. It doesn't handle fancy text layouts well, but if you don't have that it would be a safe solution.
