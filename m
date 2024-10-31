From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Thu, 31 Oct 2024 22:50:34 +0000
Message-ID: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There has been talk to better handle runtime inputs for nixpkgs.
Now that the wrapper sees the plugins directly it's easier to collect plugin runtime dependencies. 
I am not sure how other ecosystems do it (`runtimeDependencies` ? passthru.runtimeDeps ? ) but we could go through each plugin dependencies and add them to PATH in the wrapper.

For reference: 
https://github.com/NixOS/nixpkgs/issues/347093
https://github.com/NixOS/nixpkgs/pull/208029

cc interested folks @khaneliman @GaetanLepage @figsoda @PerchunPak @mrcjkb 

This should probably wait for after the nixos 24.11 release to give us more time to experiment but a proposition could be made beforehand.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352738
