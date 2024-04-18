From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] godot_4: 4.2.1-stable -> 4.2.2-stable
Date: Thu, 18 Apr 2024 18:42:23 +0000
Message-ID: <305118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305118
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

godot_4: 4.2.1-stable -> 4.2.2-stable

Release: https://github.com/godotengine/godot-builds/releases/tag/4.2.2-stable

godot_4-export-templates: init 4.2.2-stable

On `pkgs/by-name` check, I found weird to move this to `pkgs/by-name` because I was expecting this to exist at Godot 4 directory. Which also matches Godot 3 structure that already exists.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305118
base-commit: 95d8be4d3c0cb6c1393a7b6c6d4cc962c9f8fd5e
