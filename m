From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput doesn't automatically get disabled when enabling synaptics in configuration.nix
Date: Tue, 23 Jan 2024 08:37:09 +0000
Message-ID: <283166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

A clear and concise description of what the bug is.
in configuration.nix you can't declare "services.xserver.synaptics.enable = true" without also declaring "services.xserver.libinput.enable = false".

**Expected behavior**

I expected for nix to automatically turn off 

**Additional context**

I had libinput enabled in my configuration and was attempting to switch over to synaptics.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283166
