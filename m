From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.CopilotChat-nvim: init at 2024-05-08
Date: Tue, 14 May 2024 07:13:26 +0000
Message-ID: <310697.c2109448981@nixpkgs.nixlore.dev>
In-Reply-To: <310697@nixpkgs.nixlore.dev>
References: <310697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310697#issuecomment-2109448981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin  depends on `plenary.nvim` and `copilot.lua`. You need to add those dependencies to `vim/plugins/overrides.nix`.
