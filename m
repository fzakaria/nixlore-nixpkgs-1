From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Wed, 16 Oct 2024 18:54:16 +0000
Message-ID: <348370.c2417673516@nixpkgs.nixlore.dev>
In-Reply-To: <348370@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#issuecomment-2417673516
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348370`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- citrix_workspace (citrix_workspace_24_05_0)
- citrix_workspace_23_09_0
- citrix_workspace_23_11_0
- citrix_workspace_24_02_0

  :white_check_mark: 5 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man
- openvas-smb

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man
- openvas-smb

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- openvas-smb

  :white_check_mark: 4 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openvas-smb

  :white_check_mark: 4 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man
