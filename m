From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: init at 1.0.0-rc3
Date: Sun, 06 Apr 2025 09:37:27 +0000
Message-ID: <268665.c2781332488@nixpkgs.nixlore.dev>
In-Reply-To: <268665@nixpkgs.nixlore.dev>
References: <268665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268665#issuecomment-2781332488
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelreyrol @drupol @shyim 

Thanks for packaging this, I'm looking to create php apps as standalone binaries using frankenphp, does it make sense for this PKG to support this or does it need a new nix build function like `buildComposerPkg`, named as `buildPHPFrankenApp` or something.

Goal is that in a single build it reads composer.json, downloads deps, configures extensions for frankenphp and finally outputs the binary. This binary alone is enough to run the app. This would be especially nice for symfony apps.

See the docs for embedding php code:
https://frankenphp.dev/docs/embed/
