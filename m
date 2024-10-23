From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] morgen: bump electron version to electron_32
Date: Wed, 23 Oct 2024 04:19:41 +0000
Message-ID: <350630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350630
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **morgen: bump electron version to electron_32**

Bump Electron version of morgen from Electron 30 to Electron 32. Tested, but the app never launches for me - not with E30, nor with E32. Likely cause is Wayland, but unsure.

See: #350549

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350630
base-commit: ca91897506088d82f998c27beb4ab2fc24439c84
