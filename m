From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.llama-vim: init at 2025-01-24
Date: Fri, 24 Jan 2025 10:34:46 +0000
Message-ID: <376352.c2612200553@nixpkgs.nixlore.dev>
In-Reply-To: <376352@nixpkgs.nixlore.dev>
References: <376352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376352#issuecomment-2612200553
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that did the the trick! `nix run .#vimPluginsUpdater -- add "ggml-org/llama.vim"`
