From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsearpc: 3.3-20230626 -> 3.3-20241031 fix build with GCC14
Date: Sun, 29 Dec 2024 13:42:08 +0000
Message-ID: <368185.r2524950221@nixpkgs.nixlore.dev>
In-Reply-To: <368185@nixpkgs.nixlore.dev>
References: <368185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368185#pullrequestreview-2524950221
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368185`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- seafile-server (python312Packages.seaserv)
- python313Packages.seaserv
- seahub

  :white_check_mark: 4 packages built:

- libsearpc (python312Packages.pysearpc)
- python313Packages.pysearpc
- seafile-client
- seafile-shared

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
