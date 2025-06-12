From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcphub.nvim: start at 3.3.0
Date: Thu, 12 Jun 2025 22:31:34 +0000
Message-ID: <390406.c2968329330@nixpkgs.nixlore.dev>
In-Reply-To: <390406@nixpkgs.nixlore.dev>
References: <390406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390406#issuecomment-2968329330
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whiel trying to set it up myself I found that mcphub.nvim has a flake (which doesn't work out of the box https://github.com/ravitemer/mcphub.nvim/issues/34#issuecomment-2860488035) and mcp-hub has a flake too https://github.com/ravitemer/mcp-hub/blob/main/flake.nix so one can copy/paste those and possibly add a `passthru.initLua` to help users configure it.
