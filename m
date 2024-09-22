From: "ViaoV" <ViaoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: freecad-0.21.2
Date: Sun, 22 Sep 2024 19:44:47 +0000
Message-ID: <343250.c2366935103@nixpkgs.nixlore.dev>
In-Reply-To: <343250@nixpkgs.nixlore.dev>
References: <343250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343250#issuecomment-2366935103
X-GitHub-Login: ViaoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using a flake based config:

```
nix flake update
nixos-rebuild
```
got it installed for me
