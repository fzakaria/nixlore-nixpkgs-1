From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoadd passthru.initLua to init.lua for neovim plugins
Date: Thu, 31 Oct 2024 23:09:38 +0000
Message-ID: <352741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352741
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In https://github.com/NixOS/nixpkgs/issues/172538, we introduced an optional `passthru.initLua` (undocumented ofc) to expose the minimal configuration that make a plugin work in nixos (several examples in the linked post).

I propose we add an `autoconfigurePlugins ? false` as a wrapper attribute to automatically add those configs to the generated init.lua ?

We can turn it on once we confirm it works as intended ?

### Steps to reproduce
cc @NixOS/neovim

## Technical details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352741
