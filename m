From: "hashcube-dev" <hashcube-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.wpilibsuite.vscode-wpilib
Date: Thu, 10 Apr 2025 20:20:41 +0000
Message-ID: <393313.c2795072821@nixpkgs.nixlore.dev>
In-Reply-To: <393313@nixpkgs.nixlore.dev>
References: <393313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393313#issuecomment-2795072821
X-GitHub-Login: hashcube-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> configures the IDE and Gradle to use the packaged version of Java and sets up some intellisense details. 

I've yoinked my WPILib VSCode `settings.json` and changed settings to match what it would be in NixOS, unless there is some other configuration that is necessary to make it work (either at all or better)

> We also install a modified version of VS Code with everything bundled to avoid external upgrades breaking teams (VS Code upgrades have broken teams mid-season before).

Nix Flakes solves this by stating the commit of nixpkgs to use in a `flake.lock` file.
