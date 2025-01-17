From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/mediamtx: restart service on failure
Date: Fri, 17 Jan 2025 16:36:33 +0000
Message-ID: <374588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374588
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had mediamtx crash and fail to restart, this will make sure it actually restarts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374588
base-commit: 123138b3cca3177b014a787f3b407994e13c97ee
