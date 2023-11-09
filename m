From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: texstudio for macOS
Date: Thu, 09 Nov 2023 23:12:54 +0000
Message-ID: <266548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266548
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texstudio is already provided on linux: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/editors/texstudio/default.nix


texstudio is a cross-platform software. By setting up `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` on my darwin-aarch64, texstudio compiles and runs successfully.

@ajs124  @cfouche can you have a look? Thank you.

**Metadata**

* homepage URL: https://www.texstudio.org/
* source URL: https://github.com/texstudio-org/texstudio/
* license: gpl2+
* platforms:  darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266548
