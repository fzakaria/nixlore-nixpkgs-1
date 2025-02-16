From: "TrueDoctor" <TrueDoctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: replace libxkbcommon by xkeyboard_config
Date: Sun, 16 Feb 2025 23:54:55 +0000
Message-ID: <382635.c2661685750@nixpkgs.nixlore.dev>
In-Reply-To: <382635@nixpkgs.nixlore.dev>
References: <382635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382635#issuecomment-2661685750
X-GitHub-Login: TrueDoctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did also run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` but I'm not quite sure how to interpret these results, I would have assumed, that nothing depends on this package. Here are the results:

--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
magnetophonDSP.ConstantDetuneChorus

1 package blacklisted:
nixos-install-tools

24 packages failed to build:
emscriptenPackages.libxml2 emscriptenPackages.libxml2.bin emscriptenPackages.libxml2.dev emscriptenPackages.libxml2.devdoc emscriptenPackages.xmlmirror emscriptenPackages.xmlmirror.doc goose-cli protoc-gen-es python312Packages.atomman python312Packages.atomman.dist python312Packages.cufflinks python312Packages.cufflinks.dist python312Packages.phonopy python312Packages.phonopy.dist python312Packages.rerun-sdk python312Packages.rerun-sdk.dist python312Packages.sumo python312Packages.sumo.dist python313Packages.cufflinks python313Packages.cufflinks.dist python313Packages.rerun-sdk python313Packages.rerun-sdk.dist sm64coopdx vscode-extensions.rust-lang.rust-analyzer

159 packages built:
abcmidi amdgpu_top anyk anytype argon arma3-unix-launcher azuredatastudio binaryen bisq2 changedetection-io changedetection-io.dist clorinde discord emscripten emscriptenPackages.json_c emscriptenPackages.json_c.dev emscriptenPackages.zlib ente-web faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faust2sc faustPhysicalModeling faustlive flashrom frigate garble gdtoolkit_4 gdtoolkit_4.dist glab golangci-lint guitarix hifile home-assistant-component-tests.homee intel-compute-runtime intel-compute-runtime-legacy1 intel-compute-runtime-legacy1.drivers intel-compute-runtime.drivers jay jellyfin-tui kapitonov-plugins-pack klee level-zero liana lldap lldap-cli lua51Packages.fzf-lua lua51Packages.lzextras lua52Packages.fzf-lua lua52Packages.lzextras lua53Packages.fzf-lua lua53Packages.lzextras lua54Packages.fzf-lua lua54Packages.lzextras luajitPackages.fzf-lua luajitPackages.lzextras magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mooSpace mopac oils-for-unix open-music-kontrollers.mephisto openvino openvino.python pagefind pairdrop pdftitle pdftitle.dist pretix pretix.dist protonplus python312Packages.django-otp python312Packages.django-otp-webauthn python312Packages.django-otp-webauthn.dist python312Packages.django-otp.dist python312Packages.django-two-factor-auth python312Packages.django-two-factor-auth.dist python312Packages.openvino python312Packages.pyhomee python312Packages.pyhomee.dist python312Packages.translation-finder python312Packages.translation-finder.dist python312Packages.unstructured-inference python312Packages.unstructured-inference.dist python312Packages.weblate-language-data python312Packages.weblate-language-data.dist python313Packages.django-otp python313Packages.django-otp-webauthn python313Packages.django-otp-webauthn.dist python313Packages.django-otp.dist python313Packages.django-two-factor-auth python313Packages.django-two-factor-auth.dist python313Packages.openvino python313Packages.pyhomee python313Packages.pyhomee.dist python313Packages.translation-finder python313Packages.translation-finder.dist python313Packages.unstructured-inference python313Packages.unstructured-inference.dist python313Packages.weblate-language-data python313Packages.weblate-language-data.dist qmk qmk.dist ra-multiplex raspberrypi-eeprom rerun rsop rust-analyzer rust-analyzer-unwrapped shot-scraper shot-scraper.dist stp surrealdb-migrations tambura teleport teleport.client teleport_15 teleport_15.client teleport_17 teleport_17.client tetrio-plus tinygo tpsecore ugrep unstructured-api vimPlugins.CopilotChat-nvim vimPlugins.YouCompleteMe vimPlugins.advanced-git-search-nvim vimPlugins.copilot-lualine vimPlugins.easy-dotnet-nvim vimPlugins.fzf-lua vimPlugins.lualine-lsp-progress vimPlugins.lualine-nvim vimPlugins.lzextras vimPlugins.obsidian-nvim vimPlugins.octo-nvim vimPlugins.oil-nvim vimPlugins.vim-go vimPluginsUpdater vlang weblate weblate.dist weblate.static ycmd zydis
