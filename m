From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: remove unneeded workaround for 3D graphics usage
Date: Sat, 14 Jun 2025 13:33:59 +0000
Message-ID: <416690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416690
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also the discussion upstream:
https://github.com/root-project/root/issues/14778

@veprbl. Very likely the situation changed a lot when we moved to `builtin_clang=OFF`, and now the workaround doesn't appear to be necessary anymore.

I validated that the 3D graphics is working by successfully running this 3D graphics tutorial:
https://root.cern/doc/master/glViewerExercise_8C.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416690
base-commit: dcf029069195422df637d2138eb08a0976539a29
