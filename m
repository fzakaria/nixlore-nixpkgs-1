From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-remote-build.nix NixOS module does not allow configuring ssh port
Date: Fri, 28 Feb 2025 22:47:02 +0000
Message-ID: <385924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385924
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-remote-build.nix NixOS module does not allow configuring which port to use for sshing into the remote machine. Setting an ssh port other than 22 is standard practice afaik to reduce spam.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385924
