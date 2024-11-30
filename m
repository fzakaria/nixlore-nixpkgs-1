From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sat, 30 Nov 2024 21:38:27 +0000
Message-ID: <356387.c2509393007@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-2509393007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a list of all the packages *in `pkgs/by-name`* that still refer to `pcre` (may not be complete):
- [ ] `adriconf`
- [ ] `aegisub`
- [x] `ansel`
- [ ] `apvlv`
- [ ] `argyllcms`
- [ ] `atheme`
- [ ] `audacity`
- [ ] `bambu-studio`
- [ ] `blendfarm`
- [ ] `chow-kick`
- [ ] `chow-phaser`
- [ ] `chow-tape-model`
- [ ] `classads`
- [ ] `contour`
- [ ] `cppcheck`
- [ ] `cppcms`
- [ ] `cpu-x`
- [ ] `createrepo_c`
- [x] `dablin`
- [ ] `darktable`
- [ ] `dico`
- [ ] `edbrowse`
- [ ] `ethtool`
- [ ] `ettercap`
- [ ] `evolution-data-server`
- [ ] `ezquake`
- [x] `fastfetch`
- [ ] `fntsample`
- [ ] `frei0r`
- [ ] `gmt`
- [ ] `gromit-mpx`
- [ ] `gsmartcontrol`
- [ ] `haka`
- [ ] `hardinfo`
- [ ] `hashlink`
- [ ] `hybridreverb2`
- [ ] `hyperscan`
- [ ] `hyprpaper`
- [ ] `igprof`
- [ ] `infamousPlugins`
- [ ] `inspircd`
- [ ] `io`
- [ ] `ivan`
- [ ] `jiten`
- [ ] `kamailio`
- [ ] `kermit-terminal`
- [ ] `kismet`
- [ ] `lemminx`
- [ ] `libgaminggear`
- [x] `liblognorm`
- [ ] `libmp3splt`
- [ ] `libr3`
- [ ] `lightdm-enso-os-greeter`
- [ ] `lightspark`
- [ ] `logstalgia`
- [ ] `luastatus`
- [x] `maildrop`
- [ ] `megacmd`
- [ ] `memtier-benchmark`
- [ ] `min`
- [ ] `miraclecast`
- [ ] `mkbootimage`
- [ ] `modsecurity_standalone`
- [ ] `mosdepth`
- [ ] `mpfr`
- [ ] `mutt`
- [ ] `mydumper`
- [ ] `neko`
- [ ] `neocomp`
- [ ] `ngrep`
- [ ] `nim-2_2`
- [ ] `nim-unwrapped-2_2`
- [ ] `nimmm`
- [ ] `nnn`
- [ ] `nrpl`
- [ ] `omxplayer`
- [ ] `oobicpl`
- [ ] `opencollada`
- [ ] `openscap`
- [ ] `pnmixer`
- [ ] `poke`
- [ ] `polybar`
- [ ] `pplatex`
- [ ] `prboom-plus`
- [ ] `proxysql`
- [ ] `rcon`
- [ ] `rdup`
- [ ] `renderdoc`
- [ ] `rewritefs`
- [ ] `root5`
- [ ] `root`
- [ ] `rpm-ostree`
- [ ] `rspamd`
- [ ] `serd`
- [ ] `shadowsocks-libev`
- [ ] `silver-searcher`
- [ ] `simh`
- [ ] `slang`
- [ ] `smuview`
- [ ] `sngrep`
- [ ] `sniproxy`
- [ ] `snort`
- [ ] `solvespace`
- [ ] `sonarlint-ls`
- [ ] `sratom`
- [ ] `swig3`
- [ ] `swig`
- [x] `syslogng`
- [ ] `taterclient-ddnet`
- [ ] `ted`
- [ ] `tenacity`
- [ ] `thc-hydra`
- [ ] `the-foundation`
- [ ] `tintin`
- [ ] `tiscamera`
- [ ] `touchegg`
- [ ] `trafficserver`
- [ ] `transmission_3`
- [ ] `ucg`
- [ ] `ultrastardx`
- [ ] `uwsgi`
- [ ] `vectorscan`
- [ ] `vimpc`
- [x] `wget`: https://github.com/NixOS/nixpkgs/pull/360567
- [ ] `whatsapp-for-linux`
- [ ] `xastir`
- [ ] `xautoclick`
- [ ] `xneur`
- [ ] `yara`
- [ ] `yoshimi`
- [ ] `zoneminder`

This is probably going to be much harder than expected.
