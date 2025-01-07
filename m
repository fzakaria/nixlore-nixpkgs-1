From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Tue, 07 Jan 2025 17:25:51 +0000
Message-ID: <370753.c2575852929@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#issuecomment-2575852929
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370753`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- python312Packages.djangosaml2
- python312Packages.djangosaml2.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python313Packages.djangosaml2
- python313Packages.djangosaml2.dist
- python313Packages.pysaml2
- python313Packages.pysaml2.dist
- seahub

  :white_check_mark: 2 packages built:

- seafile-server (python312Packages.seaserv)
- python313Packages.seaserv
