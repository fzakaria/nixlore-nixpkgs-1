From: "TheOneWithTheBraid" <TheOneWithTheBraid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: Missing vfkit executable on Darwin
Date: Wed, 08 May 2024 16:09:13 +0000
Message-ID: <310146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310146
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent podman versions (5 afaik) require the `vfkit` executable to be shipped along with the podman installation. It looks like the current package does not provide it.

Related :

- https://github.com/containers/podman/issues/21842
- https://github.com/NixOS/nixpkgs/blob/25865a40d14b3f9cf19f19b924e2ab4069b09588/pkgs/applications/virtualization/podman/default.nix#L123

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310146
