From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfishsound: fix build with gcc14
Date: Thu, 02 Jan 2025 16:58:58 +0000
Message-ID: <370288.c2568083449@nixpkgs.nixlore.dev>
In-Reply-To: <370288@nixpkgs.nixlore.dev>
References: <370288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370288#issuecomment-2568083449
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 9 packages failed to build:

- ruby-lsp
- rubyPackages.prism
- rubyPackages_3_1.prism
- rubyPackages_3_1.ruby-lsp
- rubyPackages_3_2.prism
- rubyPackages_3_2.ruby-lsp
- rubyPackages_3_4.prism
- rubyPackages_3_4.ruby-lsp
- sonic-visualiser

  :white_check_mark: 4 packages built:

- libfishsound
- rustmission
- sonic-lineup
- tony

`sonic-visualiser` fails due to a similar issue in `librdf_raptor`, which is quite out of date. This change is intended as a base to enable fixing that as well.

The ruby build failures seem unrelated.
