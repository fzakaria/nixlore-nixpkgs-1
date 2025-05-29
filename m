From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 01:20:04 +0000
Message-ID: <404045.rc2113000486@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105764335@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105764335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113000486
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix

I planned that as a do later when needed, but now works, too.
What's  the advantage of using `lib.makeScope` for this?
