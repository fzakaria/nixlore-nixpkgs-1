From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpu-burn: upkeep
Date: Fri, 15 Dec 2023 11:19:07 +0000
Message-ID: <274428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274428
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Follow-up to https://github.com/NixOS/nixpkgs/pull/274252

- [ ] The package should stop using `cudaPackages.cudatoolkit`
- [x] The package is missing `meta.mainProgram` and the binary name (`gpu_burn`) doesn't match the attribute name (`gpu-burn`), breaking `nix3-run`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274428
