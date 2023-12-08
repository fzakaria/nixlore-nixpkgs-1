From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.6.5 -> 2.6.6
Date: Fri, 08 Dec 2023 19:34:21 +0000
Message-ID: <272979.c1847712792@nixpkgs.nixlore.dev>
In-Reply-To: <272979@nixpkgs.nixlore.dev>
References: <272979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272979#issuecomment-1847712792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PHAR hash also needs to be updated I believe: [  passthru.pharHash = "sha256-mhjho6rby5TBuv1sSpj/kx9LQ6RW70hXUTBGbhnwXdY=";](https://github.com/NixOS/nixpkgs/blob/44aea64ca7230896613f2d14c060d904ce243ad9/pkgs/development/php-packages/composer/default.nix#L8)
