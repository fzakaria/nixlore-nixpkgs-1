From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "treewide: Remove indefinite article from meta.description"
Date: Sun, 16 Jun 2024 15:05:14 +0000
Message-ID: <320283.patch.be41b89f607a@nixpkgs.nixlore.dev>
In-Reply-To: <320283@nixpkgs.nixlore.dev>
References: <320283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320283/commits/be41b89f607a13c5124931569953e0884a26a11b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With manual solving conflicts:
pkgs/applications/audio/moc/default.nix
pkgs/applications/audio/ncpamixer/default.nix
pkgs/networking/cluster/containerpilot/default.nix
pkgs/by-name/al/allmark/package.nix
pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
pkgs/servers/http/hiawatha
pkgs/tools/filesystems/tmsu

This reverts #317959

That PR does not clearly indicate that it adds a new rule, and does not
put the modifications to the document in a separate commit, thus
avoiding the discussion of adding a new rule. Such rules obviously
deserve more discussion.

Personally, I don't think this modification makes any sense, and often
makes reading descriptions less intuitive. Some people also noted that
this is not grammatically appropriate, or is unnecessarily too strict.
---
[nixlore: this commit changes 6501 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/be41b89f607a13c5124931569953e0884a26a11b.patch
