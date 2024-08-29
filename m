From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "vimPlugins.lualine-nvim: add nvim-web-devicons dependency"
Date: Thu, 29 Aug 2024 14:34:38 +0000
Message-ID: <338164.c2317896906@nixpkgs.nixlore.dev>
In-Reply-To: <338164@nixpkgs.nixlore.dev>
References: <338164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338164#issuecomment-2317896906
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The knock-on effect is Telescope still has a bug where it detects if the `devicons` plugin exists, if so *and* `disable_devicons = true` is not set, show the devicons Unicode replacements. However, the plugin’s logic is broken (& has been since 2022) & now unknown boxes are showing up in my ediotor in places they shouldn’t …& I can’t configure out my way out of it. I would prefer less/optional dependencies tho in comparison to needing to disable features for a plugin I wasn’t asking for.
