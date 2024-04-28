From: "roman3pm" <roman3pm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.llm-nvim: init at 2024-02-22
Date: Sun, 28 Apr 2024 18:50:31 +0000
Message-ID: <306828.c2081598850@nixpkgs.nixlore.dev>
In-Reply-To: <306828@nixpkgs.nixlore.dev>
References: <306828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306828#issuecomment-2081598850
X-GitHub-Login: roman3pm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how does it find llm-ls ? anything we should patch here ?

It tries to install llm-ls with meson and not works out of the box. It can be easily overridden by setting up `lsp.bin_path = "${pkgs.llm-ls}/bin/llm-ls"` in plugin config.
