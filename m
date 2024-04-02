From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-09-14 -> unstable-2023-12-31
Date: Tue, 02 Apr 2024 14:25:34 +0000
Message-ID: <273694.c2032189277@nixpkgs.nixlore.dev>
In-Reply-To: <273694@nixpkgs.nixlore.dev>
References: <273694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273694#issuecomment-2032189277
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pdg137 I'm afraid I don't get that warning:

```
~/Desktop/test
❯ nix-shell -p home-manager

~/Desktop/test via  impure (shell)
❯ home-manager --version
23.11-pre

~/Desktop/test via  impure (shell)
❯ home-manager init .
Creating ./home.nix...
Creating ./flake.nix...

~/Desktop/test via  impure (shell)
❯ home-manager build -f home.nix
these 8 derivations will be built:
  /nix/store/yqzf2abdi37lmnk97m1hhnh19p0nw9wl-hm_environment.d10homemanager.conf.drv
  /nix/store/1nw8x4ra3sbm52p3qrnl9qhgc6c8sijp-home-manager-files.drv
  /nix/store/34an8x3cmm82wc3n34312y32ah4sxrks-check.drv
  /nix/store/m7b0vg1ina3gjrxpgf1pazy6p0g6igys-hm-session-vars.sh.drv
  /nix/store/vjrjb307mpddk3dzrjf7jla3406xn2lk-home-manager.drv
  /nix/store/j9dr0lkj2rmr98idjlv86zs3dnaghbs2-home-manager-path.drv
  /nix/store/a7x1n2xn6jr95g68zjviw3rc4x82983f-activation-script.drv
  /nix/store/ravs0xy22y0z5cwx2m09054myw6pnl4v-home-manager-generation.drv
building '/nix/store/34an8x3cmm82wc3n34312y32ah4sxrks-check.drv'...
building '/nix/store/m7b0vg1ina3gjrxpgf1pazy6p0g6igys-hm-session-vars.sh.drv'...
building '/nix/store/yqzf2abdi37lmnk97m1hhnh19p0nw9wl-hm_environment.d10homemanager.conf.drv'...
building '/nix/store/vjrjb307mpddk3dzrjf7jla3406xn2lk-home-manager.drv'...
building '/nix/store/1nw8x4ra3sbm52p3qrnl9qhgc6c8sijp-home-manager-files.drv'...
install: creating directory '/nix/store/1r7nyl9yk2v5dqf4ppvijxjpszmgicj3-home-manager'
install: creating directory '/nix/store/1r7nyl9yk2v5dqf4ppvijxjpszmgicj3-home-manager/bin'
'/nix/store/8y9r5vmbgz5bx42j4dal63lph6lxs76i-home-manager' -> '/nix/store/1r7nyl9yk2v5dqf4ppvijxjpszmgicj3-home-manager/bin/home-manager'
building '/nix/store/j9dr0lkj2rmr98idjlv86zs3dnaghbs2-home-manager-path.drv'...
created 210 symlinks in user environment
building '/nix/store/a7x1n2xn6jr95g68zjviw3rc4x82983f-activation-script.drv'...
building '/nix/store/ravs0xy22y0z5cwx2m09054myw6pnl4v-home-manager-generation.drv'...
/nix/store/7gnzwjg5pp8qsbnw31bczgignkknk6sc-home-manager-generation
this derivation will be built:
  /nix/store/6c7fcgalj1255x7w6yx8gjsbngv04qig-hm-news.json.drv
building '/nix/store/6c7fcgalj1255x7w6yx8gjsbngv04qig-hm-news.json.drv'...

There are 78 unread and relevant news items.
Read them by running the command "home-manager news".
```

That PR will bump `home-manager`'s version in `release-23.11`. Note that is not `nixos-23.11`. I'm not 100% sure, but if I had to guess, that might be in preparation for the upcoming 24.05 NixOS release.
