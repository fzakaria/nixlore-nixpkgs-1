From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] graalvm-ce: fix native-image standalone usage by wrapping Nix env variables
Date: Sat, 26 Oct 2024 17:44:42 +0000
Message-ID: <351494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351494
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #350909

Addresses the problem introduced by the upstream. GraalVM started sanitizing the environment, so Nix wrappers fail: https://github.com/oracle/graal/issues/7502

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351494
base-commit: dc9eb760396d9ec5a8c88ad1a23c569fe12b8cc7
