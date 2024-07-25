From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs CI is failling with "429 (Too Many Requests)."
Date: Thu, 25 Jul 2024 19:21:22 +0000
Message-ID: <329980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329980
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CI is failing with "Response status code does not indicate success: 429 (Too Many Requests)" error.

### Steps to reproduce

Look at GitHub action log
https://github.com/NixOS/nixpkgs/actions/runs/10100161460/job/27930878536?pr=329978

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329980
