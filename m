From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 20 Jan 2025 15:29:30 +0000
Message-ID: <375328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XRSH is a WebXR terminal console which works in the browser 

website: https://xrsh.isvery.ninja
repo: https://codeberg.org/xrsh/xrsh

Usage: 

1. `nix-shell -p xrsh thttpd`
2. `thttpd -p 8080 -d /nix/store/5q4vd50gmh52jh48z62ln1j05xzfh1fz-xrsh-0.142`
3. point your browser to localhost:8080
4. profit!

> note: no webserver is included, so that doesn't interfere with the other
distribution channels and doesn't create additional maintenance overhead.

[X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375328
base-commit: 761878d564c5cfb4cfa9228e464a746c2be40069
