From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] s6: 2.12.0.0 -> 2.12.0.2
Date: Sat, 25 Nov 2023 01:44:01 +0000
Message-ID: <269771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The main change is:

  bugfix: s6-svscan didn't delay killing until scan. Prepare for 2.12.0.1
  https://git.skarnet.org/cgi-bin/cgit.cgi/s6/commit/?id=2598c3ce94f6f292bdd234020709af034c27d262

which apparently had a bug in the bugfix and was amended by

  Prepare for 2.12.0.2; fix scheduling of rescans/restarts in s6-svscan
  https://git.skarnet.org/cgi-bin/cgit.cgi/s6/commit/?id=8d032b7ff814b08aba0b23c03cdd589eae98d22a
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269771
base-commit: 5542f1770eb4d7023ee4749f6d0ab51d8eba7725
