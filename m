From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 18:12:23 +0000
Message-ID: <340470.rc2051780346@nixpkgs.nixlore.dev>
In-Reply-To: <340470.rc2051761893@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev> <340470.rc2051761893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#discussion_r2051780346
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix

I think if v2 expression is simpler and unlikely to change much, it makes all the sense to keep it separate and frozen; overrides makes sense when we expect more common changes to both versions than divergent changes.
