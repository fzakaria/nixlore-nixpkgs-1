From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: fix module-roc-sink explicity specifying sender packet encoding
Date: Mon, 24 Jun 2024 11:03:18 +0000
Message-ID: <322151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322151
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipewire: fix module-roc-sink explicity specifying sender packet encoding

CyberShadow [reports success](https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2185964928) with this patch. I haven't tested.
Per K900 [comment](https://github.com/NixOS/nixpkgs/pull/322029#issuecomment-2185317650), failing passthru test is assumed to be unrelated.

Fixes regression:
https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2185279926

Thanks CyberShadow for the fix.

Draft: Needs to target `next-staging`. Because it's a [fix to hydra builds](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging). I suppose.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322151
base-commit: a619546ecad2a21f1d0208f36f497eaf3582ff95
