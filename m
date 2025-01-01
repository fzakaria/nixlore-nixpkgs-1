From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 01 Jan 2025 18:06:02 +0000
Message-ID: <327982.c2567097692@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2567097692
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent some time tinkering with this only to later realize Firefox itself doesn't build on `aarch64-darwin` (my current machine) via nixpkgs.

FWIW firefox-unwrapped now builds on darwin thanks to some recent hard work by Randy Eckenrode (@reckenrode ). See "https://github.com/NixOS/nixpkgs/pull/350384" and "https://github.com/NixOS/nixpkgs/pull/346043".

Latest nixpkgs-unstable isn't in hydra but e.g. this one is:

    nix build -L github:nixos/nixpkgs/af51545ec9a44eadf3fe3547610a5cdd882bc34e#legacyPackages.aarch64-darwin.firefox-unwrapped
