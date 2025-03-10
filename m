From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-chrome: add libuuid to update script path
Date: Mon, 10 Mar 2025 15:45:43 +0000
Message-ID: <388724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388724
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- SHOWING ERROR LOG FOR google-chrome-127.0.6533.99 ----------------------

/var/cache/nixpkgs-update/worker/worktree/google-chrome/pkgs/by-name/go/google-chrome/update.sh: line 65: uuidgen: command not found
```

Apparently `ryantm` bot doesn't even have util-linux in its PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388724
base-commit: 3294be963917068882372a6c63a98851d287618b
