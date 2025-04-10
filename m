From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bicep-lsp: init 0.34.44
Date: Thu, 10 Apr 2025 18:04:45 +0000
Message-ID: <397765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397765
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bicep-lsp: init 0.34.44
  https://github.com/Azure/bicep/tree/v0.34.44

- vscode-extensions.ms-azuretools.vscode-bicep: init 0.34.44
  https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-bicep

I have added extra documentation to the wiki: https://wiki.nixos.org/wiki/Bicep

Still, I think, the comments in package as proposed should be kept because these configurations are hard to come by and not obvious. Users will need it, and it increases the odds of users bumping into it.

Atm I don't know how to avoid these configurations. In a perfect world, adding bicep VSCode extension, should automatically configure VScode as that: (1) adding +3 extra extensions (2) setting VSCode configuration settings.

Maybe VSCode extensions in nixpkgs should have a means for automatically adding extra extensions to VSCode and setting extra vscode configuration.

CC @ulrikstrid @khaneliman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397765
base-commit: d4b921eb59f8760865ffb228bd3b229b3659e866
