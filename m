From: "i11010520" <i11010520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Sun, 09 Mar 2025 03:56:39 +0000
Message-ID: <388238.c2708656775@nixpkgs.nixlore.dev>
In-Reply-To: <388238@nixpkgs.nixlore.dev>
References: <388238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388238#issuecomment-2708656775
X-GitHub-Login: i11010520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring doc/test targets temporarily to overcome kitty build error:
```
  programs.kitty = {
    enable = true;
    package = pkgs.kitty.overrideAttrs (oldAttrs: {
      makeFlags = [ "app" ];
    });
```
