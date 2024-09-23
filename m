From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 05:03:48 +0000
Message-ID: <343821.c2367244558@nixpkgs.nixlore.dev>
In-Reply-To: <343821@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#issuecomment-2367244558
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- nix build path:$(pwd):python3Packages.confusable-homoglyphs
+++ nix build path:$(pwd)#python3Packages.confusable-homoglyphs
```
There is a typo.
