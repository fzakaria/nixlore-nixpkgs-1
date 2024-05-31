From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Fri, 31 May 2024 22:04:08 +0000
Message-ID: <316239.c2143036917@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2143036917
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nix-build -A qtile-unwrapped.passthru.tests.qtile`
```
error: Default graphical session, 'none+qtile', not found.
       Valid names for 'services.displayManager.defaultSession' are:
         qtile
         none+icewm
```
