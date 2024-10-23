From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] antares: modernize; remove electron override
Date: Wed, 23 Oct 2024 03:43:20 +0000
Message-ID: <350627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350627
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **antares: modernize derivation**
- **antares: remove redundant Electron override**

Removes the Electron override for antares in `all-packages.nix`. While I was
looking at the derivation, I also updated some parts to better reflect current
nixpkgs standards and added changelog.

See: #350549

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350627
base-commit: aa1c556c891efe4b43aa87a2e32df977c389119e
