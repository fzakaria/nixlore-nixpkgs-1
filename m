From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: build spectre_oxi
Date: Wed, 03 Jan 2024 14:24:11 +0000
Message-ID: <277567.r1802230033@nixpkgs.nixlore.dev>
In-Reply-To: <277567@nixpkgs.nixlore.dev>
References: <277567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277567#pullrequestreview-1802230033
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff LGTM.
It builds fine on linux (x86 and arm) but not on darwin.
It might be related to [this](https://github.com/nvim-pack/nvim-spectre/issues/185).
Maybe try to add the flags mentioned in the issue description.
