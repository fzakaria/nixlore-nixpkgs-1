From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vscode-with-profile
Date: Sun, 15 Oct 2023 12:51:01 +0000
Message-ID: <261205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261205
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Declaratively manage a VSCode instance's profile

### The problem

1. When opening up multiple instances of VSCode, each with their own extension overrides using `vscode-with-extensions`, only the extensions found for the first instance are persisted and all the other instances use those instead of overriding their own. This is likely due to `vscode-with-extensions` using a common extensions path here:

https://github.com/NixOS/nixpkgs/blob/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593/pkgs/applications/editors/vscode/with-extensions.nix#L60-L62

2. There is no declarative way of defining custom settings for VSCode (I can use `.vscode/settings.json` within each folder, but that's not ideal)
3. The same goes for snippets.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261205
