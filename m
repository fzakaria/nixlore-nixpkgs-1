From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bump luarocks packages
Date: Thu, 07 Dec 2023 11:34:23 +0000
Message-ID: <272647.c1845182876@nixpkgs.nixlore.dev>
In-Reply-To: <272647@nixpkgs.nixlore.dev>
References: <272647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272647#issuecomment-1845182876
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status (nixpkgs-review against master):

```console
20 packages marked as broken and skipped:
lua52Packages.gitsigns-nvim lua52Packages.telescope-manix lua52Packages.telescope-nvim lua53Packages.gitsigns-nvim lua53Packages.telescope-manix lua53Packages.telescope-nvim lua54Packages.cqueues lua54Packages.cyan lua54Packages.gitsigns-nvim lua54Packages.http lua54Packages.ldoc lua54Packages.lush-nvim lua54Packages.luuid lua54Packages.nvim-cmp lua54Packages.plenary-nvim lua54Packages.sqlite lua54Packages.teal-language-server lua54Packages.telescope-manix lua54Packages.telescope-nvim lua54Packages.tl

53 packages failed to build:
lua51Packages.busted lua51Packages.cyan lua51Packages.fzy lua51Packages.lua-resty-openidc lua51Packages.lua_cliargs lua51Packages.luuid lua51Packages.teal-language-server lua51Packages.tl lua51Packages.toml-edit lua51Packages.vusted lua52Packages.busted lua52Packages.cyan lua52Packages.fzy lua52Packages.lua-resty-openidc lua52Packages.lua_cliargs lua52Packages.luuid lua52Packages.teal-language-server lua52Packages.tl lua52Packages.toml-edit lua52Packages.vusted lua53Packages.busted lua53Packages.cyan lua53Packages.fzy lua53Packages.lua-resty-openidc lua53Packages.lua_cliargs lua53Packages.luuid lua53Packages.teal-language-server lua53Packages.tl lua53Packages.toml-edit lua53Packages.vusted lua54Packages.busted lua54Packages.fzy lua54Packages.lua-resty-openidc lua54Packages.lua_cliargs lua54Packages.toml-edit lua54Packages.vusted luajitPackages.busted luajitPackages.cyan luajitPackages.fzy luajitPackages.lua-resty-openidc luajitPackages.lua_cliargs luajitPackages.luuid luajitPackages.teal-language-server luajitPackages.tl luajitPackages.toml-edit luajitPackages.vusted nvimpager rehex sile sile.dev sile.doc sile.man vimPlugins.nvim-teal-maker

135 packages built:
awesome awesome.doc fnlfmt knot-resolver knot-resolver.dev lua51Packages.cqueues lua51Packages.fennel lua51Packages.fidget-nvim lua51Packages.gitsigns-nvim lua51Packages.haskell-tools-nvim lua51Packages.http lua51Packages.ldoc lua51Packages.lrexlib-gnu lua51Packages.lrexlib-pcre lua51Packages.lrexlib-posix lua51Packages.lua-iconv lua51Packages.lua-messagepack lua51Packages.lua-resty-jwt lua51Packages.lua-resty-openssl lua51Packages.lua-resty-session lua51Packages.lua-rtoml lua51Packages.lualdap lua51Packages.lush-nvim lua51Packages.moonscript lua51Packages.nvim-cmp lua51Packages.plenary-nvim lua51Packages.rustaceanvim lua51Packages.sqlite lua51Packages.telescope-manix lua51Packages.telescope-nvim lua52Packages.cqueues lua52Packages.fennel lua52Packages.fidget-nvim lua52Packages.haskell-tools-nvim lua52Packages.http lua52Packages.ldoc lua52Packages.lrexlib-gnu lua52Packages.lrexlib-pcre lua52Packages.lrexlib-posix lua52Packages.lua-iconv lua52Packages.lua-messagepack lua52Packages.lua-resty-jwt lua52Packages.lua-resty-openssl lua52Packages.lua-resty-session lua52Packages.lua-rtoml lua52Packages.lualdap lua52Packages.lush-nvim lua52Packages.moonscript lua52Packages.nvim-cmp lua52Packages.plenary-nvim lua52Packages.rustaceanvim lua52Packages.sqlite lua53Packages.cqueues lua53Packages.fennel lua53Packages.fidget-nvim lua53Packages.haskell-tools-nvim lua53Packages.http lua53Packages.ldoc lua53Packages.lrexlib-gnu lua53Packages.lrexlib-pcre lua53Packages.lrexlib-posix lua53Packages.lua-iconv lua53Packages.lua-messagepack lua53Packages.lua-resty-jwt lua53Packages.lua-resty-openssl lua53Packages.lua-resty-session lua53Packages.lua-rtoml lua53Packages.lualdap lua53Packages.lush-nvim lua53Packages.moonscript lua53Packages.nvim-cmp lua53Packages.plenary-nvim lua53Packages.rustaceanvim lua53Packages.sqlite lua54Packages.fennel lua54Packages.fidget-nvim lua54Packages.haskell-tools-nvim lua54Packages.lrexlib-gnu lua54Packages.lrexlib-pcre lua54Packages.lrexlib-posix lua54Packages.lua-iconv lua54Packages.lua-messagepack lua54Packages.lua-resty-jwt lua54Packages.lua-resty-openssl lua54Packages.lua-resty-session lua54Packages.lua-rtoml lua54Packages.lualdap lua54Packages.moonscript lua54Packages.rustaceanvim luajitPackages.cqueues luajitPackages.fennel luajitPackages.fidget-nvim luajitPackages.gitsigns-nvim luajitPackages.haskell-tools-nvim luajitPackages.http luajitPackages.ldoc luajitPackages.lrexlib-gnu luajitPackages.lrexlib-pcre luajitPackages.lrexlib-posix luajitPackages.lua-iconv luajitPackages.lua-messagepack luajitPackages.lua-resty-jwt luajitPackages.lua-resty-openssl luajitPackages.lua-resty-session luajitPackages.lua-rtoml luajitPackages.lualdap luajitPackages.lush-nvim luajitPackages.moonscript luajitPackages.nvim-cmp luajitPackages.plenary-nvim luajitPackages.rustaceanvim luajitPackages.sqlite luajitPackages.telescope-manix luajitPackages.telescope-nvim mpvScripts.mpv-webm mudlet vimPlugins.ChatGPT-nvim vimPlugins.cmp-fuzzy-buffer vimPlugins.cmp-fuzzy-path vimPlugins.fuzzy-nvim vimPlugins.haskell-tools-nvim vimPlugins.octo-nvim vimPlugins.rustaceanvim vimPlugins.telescope-cheat-nvim vimPlugins.telescope-frecency-nvim vimPlugins.telescope-fzf-native-nvim vimPlugins.telescope-fzf-writer-nvim vimPlugins.telescope-fzy-native-nvim vimPlugins.telescope-manix vimPlugins.telescope-media-files-nvim vimPlugins.telescope-nvim vimPlugins.telescope-symbols-nvim vimPlugins.telescope-undo-nvim vimPlugins.telescope-z-nvim vimPlugins.telescope-zoxide
```

Looks like it's gonna need some more work :disappointed: 

I guess the failed `busted` build is propagating to a lot of packages...
