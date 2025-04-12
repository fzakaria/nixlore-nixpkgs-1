From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic.server: add option to specify htpasswd path.
Date: Sat, 12 Apr 2025 15:47:54 +0000
Message-ID: <398172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398172
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since https://github.com/restic/rest-server/pull/188 was merged, you can set the path to the htpasswd file for restic-server with `--htpasswd-file`. Currently it can be done with extraOptions, but it would aid discoverability to have a dedicated option for it.

Actually, it cant be done with extraOptions, as the path to htpasswd is not made accessible through systemd hardening.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398172
