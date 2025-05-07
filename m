From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webdataset: disable tests that require network on Darwin
Date: Wed, 07 May 2025 20:37:11 +0000
Message-ID: <405015.c2860276134@nixpkgs.nixlore.dev>
In-Reply-To: <405015@nixpkgs.nixlore.dev>
References: <405015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405015#issuecomment-2860276134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405015`

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.webdataset
- python312Packages.webdataset.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- rclip
- rclip.dist
