From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Update bundled tree-sitter parsers
Date: Tue, 21 May 2024 21:51:26 +0000
Message-ID: <312312.c2123499322@nixpkgs.nixlore.dev>
In-Reply-To: <312312@nixpkgs.nixlore.dev>
References: <312312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312312#issuecomment-2123499322
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling attention to a regression: inline highlighting (\`\`\`\<lang\>) is broken for me after updating, with the error noted in #312763 displayed by `:checkhealth` under `nvim -u NONE`.

edit: Actually, it seems like inline highlighting isn't broken anymore? I don't know that I did anything to fix it. Still getting the `:checkhealth` error, though.
