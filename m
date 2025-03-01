From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-02-28
Date: Sat, 01 Mar 2025 09:37:10 +0000
Message-ID: <385811.c2692101490@nixpkgs.nixlore.dev>
In-Reply-To: <385811@nixpkgs.nixlore.dev>
References: <385811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385811#issuecomment-2692101490
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only `luaPackages.nvim-scm` is failing now.

You mean lualine? `module 'nvim-web-devicons' not found`

this is because of https://github.com/nvim-neorocks/nurr/pull/45
