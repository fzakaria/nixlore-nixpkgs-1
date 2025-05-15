From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval stats comparisons are sometimes incorrect
Date: Thu, 15 May 2025 23:33:24 +0000
Message-ID: <407474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407474
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g. https://github.com/NixOS/nixpkgs/actions/runs/15051319861/attempts/1#summary-42306868879, its CPU time metric went up from the target branch, yet the mean % was negative.

Interestingly enough, https://github.com/NixOS/nixpkgs/actions/runs/15056720475/attempts/1#summary-42324229959, a later push to that same PR with no substantial changes, had the right sign on the CPU time calculation.

cc @hsjobeki

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407474
