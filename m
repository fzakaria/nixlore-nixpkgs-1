From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PR #321550 causes bugs with nix and markdown grammars
Date: Mon, 05 Aug 2024 21:43:25 +0000
Message-ID: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              @MangoIV This pr causes a regression as mentioned in https://github.com/nvim-treesitter/nvim-treesitter/issues/6870. In addition to causing problems with the nix grammar it messes with markdown/inline_markdown. Prior to nvim 10.0 it just breaks the markdown in vim help. Because of this issue markdown is displayed as source/plain text. After nvim 10.1 it throws errors like nix and hits the is-not predicate mentioned in that issue.

_Originally posted by @humemm in https://github.com/NixOS/nixpkgs/issues/321550#issuecomment-2269967316_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332580
