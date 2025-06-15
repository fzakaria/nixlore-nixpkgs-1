From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sun, 15 Jun 2025 23:20:58 +0000
Message-ID: <414318.c2974750556@nixpkgs.nixlore.dev>
In-Reply-To: <414318@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#issuecomment-2974750556
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see there's a similar packaged app for the [Belgian eID](https://github.com/NixOS/nixpkgs/blob/9255ecfc7746a238d3a924506bbd688f573d5830/pkgs/tools/security/eid-mw/default.nix#L95) and wouldn't you know it, just such a trivial module for the [German eID](https://github.com/NixOS/nixpkgs/blob/9255ecfc7746a238d3a924506bbd688f573d5830/nixos/modules/programs/ausweisapp.nix)

I noticed that the Belgian eID uses the long description attribute to warn about certain requisites of the app, maybe I'll do the same for this one.
