From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Fri, 30 Aug 2024 21:58:54 +0000
Message-ID: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syncthing as a service is already quite useful but a problem that exists is the permission to update permissions on files by syncing ownership and such.

syncthing sometimes requires setcap CAP_CHOWN,CAP_FOWNER=pe
https://docs.syncthing.net/advanced/folder-sync-ownership

Would be useful to have a second syncthing binary with setcap permissions set. (or alternatively set them on the main package, im not sure of the downsides in doing this)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338485
