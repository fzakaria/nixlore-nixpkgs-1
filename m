From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnetCorePackages.dotnet_9
Date: Sat, 09 Mar 2024 17:48:04 +0000
Message-ID: <294543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294543
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/eval/1804887?filter=dotnet_9&compare=1804879&full=#tabs-still-succeed

All dotnet_9 packages are failing on hydra because the output is ~4.2G.

It looks like binaries aren't being stripped, so I'm going to investigate build flags, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294543
