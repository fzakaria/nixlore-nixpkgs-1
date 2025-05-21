From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: clean up withPatches references post-25.05 release
Date: Wed, 21 May 2025 08:51:19 +0000
Message-ID: <409339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409339
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #409332, #405952, #407810, and #411662

This serves as a reminder to clean up the util-linux.withPatches "API", including all references to it by k8s and k3s after the 25.05 release, and the completion and merge of the newest staging cycle (#412425).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409339
