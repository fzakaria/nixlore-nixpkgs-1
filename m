From: "phucisstupid" <phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug Report: Error in `maple-mono` Package in Nixpkgs
Date: Sun, 23 Mar 2025 08:06:14 +0000
Message-ID: <392297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392297
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


#### Description
When attempting to include the `maple-mono` package in the Home Manager configuration, the following error occurs:
```
error: A definition for option `home-manager.users.phuc.home.packages."[definition 1-entry 4]"' is not of type `package'. Definition values:
       - In `/nix/store/rylbwfijn3hlys53yq6gai3rvsdq4rff-source/nix/home/packages.nix':
           {
             CN = <derivation MapleMono-CN-7.0>;
             CN-unhinted = <derivation MapleMono-CN-unhinted-7.0>;
             NF = <derivation MapleMono-NF-7.0>;
             NF-CN = <derivation MapleMono-NF-CN-7.0>;
           }
```
#### Steps to Reproduce
1. Add `maple-mono` to the `home.packages` list in the Home Manager configuration.
2. Run `darwin-rebuild switch`.
3. Observe the error message.

#### Expected Behavior
The package should be properly recognized and installed without type errors.

#### Actual Behavior
The error message suggests that `maple-mono` is not of type `package`, possibly due to incorrect attribute structure or missing package definition.

#### Additional Information
- **System:** macOS (Darwin)
- **Nix Configuration:** Using nix-darwin flake with Home Manager
- **Nix Pkgs Version:** Latest Unstable

#### Logs and Debug Information
(Include any relevant logs or debug outputs if available)

---

Let me know if you need help refining the report before submission!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392297
