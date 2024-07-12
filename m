From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli-extensions: Expose `mkAzExtension`
Date: Fri, 12 Jul 2024 09:51:37 +0000
Message-ID: <326519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326519
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs can't possibly have all versions of all Azure CLI extensions in it. Maybe a user wants to install a specific version of an extension. For instance, I wanted to try and package the SSH extension but found that `mkAzExtension` is not exposed, so I ended up just copying it. I think it would be beneficial to expose [`mkAzExtension`](https://github.com/NixOS/nixpkgs/blob/feb2849fdeb70028c70d73b848214b00d324a497/pkgs/tools/admin/azure-cli/default.nix#L41) to users.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326519
