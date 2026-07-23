From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Thu, 23 Jul 2026 17:58:07 +0000
Message-ID: <356387.c5061672001@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5061672001
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here is a list of some more things, because some was missed until now:
- [ ] luaPackages.lrexlib-pcre *unmaintained*
- [ ] factor-lang-0_99 @spacefrogg 
- [ ] springlobby @qknight (unregistered package, not listed in `all-packages.nix`)
- [x] rspamd @avnik @fpletz @nlewo https://github.com/NixOS/nixpkgs/pull/544972
- [ ] gforth (via swig fork hacks) @rafaelrc7 
- [ ] ldmud (unfree) @cpu
- [x] jiten (unfree) @obfusk 
- [x] flightgear (via openscenegraph fork) @7c6f434c @kirillrdy @philocalyst @aanderse  https://github.com/NixOS/nixpkgs/pull/545043
- [x] omxplayer *unmaintained* https://github.com/NixOS/nixpkgs/pull/545162
- [ ] python3Packages.hyperscan *unmaintained*
- [ ] lemminx @tricktron 
- [ ] sonarlint-rs @tricktron @cizordj 
- [x] nimmm @joachimschmidt557 (oversight in #526015, pcre is still referenced)
- [x] hyperscan @avnik https://github.com/NixOS/nixpkgs/pull/544972
- [x] openxray @OPNA2608 https://github.com/NixOS/nixpkgs/pull/544990
- [x] openscenegraph @aanderse @7c6f434c https://github.com/NixOS/nixpkgs/pull/545154
- [ ] modsecurity_standalone *unmaintained*
