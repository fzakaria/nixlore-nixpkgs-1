From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nodePackages.graphql-language-service-cli` Missing from nixos-unstable
Date: Sat, 15 Mar 2025 08:29:37 +0000
Message-ID: <390063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390063
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the package `nodePackages.graphql-language-service-cli` is not available in the `nixos-unstable` channel. However, it is still present in the stable `nixos-24.11` channel.

Was this package intentionally removed from unstable, or is there an issue with its dependencies? If possible, I would appreciate it if this package could be reintroduced to nixos-unstable.

i use for helix editor config.

```
       error: undefined variable 'graphql-language-service-cli'
       at /home/hervyqa/documents/git/hervyqa/swayhome/home/programs/helix.nix:4263:30:
         4262|               graphql-language-server = with nodePackages; {
         4263|                 command = "${graphql-language-service-cli}/bin/graphql-lsp";
             |                              ^
         4264|                 args = [
```

## unstable channel
![Image](https://github.com/user-attachments/assets/893e9670-a41d-4a48-b22a-3349ded5bf2a)

## 24.11 channel
![Image](https://github.com/user-attachments/assets/cb5fdaaf-52c7-4214-8c5e-14cbf5fee132)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390063
