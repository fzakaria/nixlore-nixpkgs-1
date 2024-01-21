From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "CODEOWNERS: Watch the maintainers lists"
Date: Sun, 21 Jan 2024 20:28:24 +0000
Message-ID: <282684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282684
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#275443. The signal to noise ratio on the notifications is just horrible, and the workload is a multiple of the expected due to various miscalculations. Hopefully there will soon be a CI which takes over the job anyways.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282684
base-commit: a1576f9798e0275f1ed9258c147ab898a454a80d
