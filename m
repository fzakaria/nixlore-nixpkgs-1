From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unclear how to use `python3.pkgs.mkPythonEditablePackage`
Date: Mon, 24 Mar 2025 23:40:13 +0000
Message-ID: <392909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392909
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear how `mkPythonEditablePackage` is supposed to be used. The method shown in the manual requires overriding the entire Python package set and then duplicating a lot of the packaging information from the "real" package you want to stub out.

Also, many packages have development dependencies in an `optional-dependencies` field, and it's not clear how to instruct `mkPythonEditablePackage` to install `optional-dependencies` (see #202948).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392909
