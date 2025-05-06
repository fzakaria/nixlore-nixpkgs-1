From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: does not bulid
Date: Tue, 06 May 2025 01:54:01 +0000
Message-ID: <404535.c2853021600@nixpkgs.nixlore.dev>
In-Reply-To: <404535@nixpkgs.nixlore.dev>
References: <404535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404535#issuecomment-2853021600
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghostty is explicitly marked as broken on Nix/Darwin. I'm not sure how you even got that far without overriding that. You can search the PRs and issues but it basically comes down to there are several important build dependencies that are missing or too old. Until that is fixed there is nothing to be done. I suggest you install the official Ghostty macOS app.

https://github.com/NixOS/nixpkgs/blob/979daf34c8cacebcd917d540070b52a3c2b9b16e/pkgs/by-name/gh/ghostty/package.nix#L198
