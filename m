From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{sf, terra, vapour}: fix builds on darwin
Date: Wed, 25 Sep 2024 21:42:39 +0000
Message-ID: <344498.c2375316280@nixpkgs.nixlore.dev>
In-Reply-To: <344498@nixpkgs.nixlore.dev>
References: <344498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344498#issuecomment-2375316280
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
```sh
➜ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 17 paths will be fetched (10.01 MiB download, 67.12 MiB unpacked):
  /nix/store/m0xxxwbvmfkpr2xl8xglp6pdcy2b32yr-git-2.44.0
  /nix/store/ixfyjbvrvcgjd6pvlmwd837n7gpacpsh-git-2.44.0-doc
  /nix/store/0g8hn5vicg6d2dqm4kdwdn6pfq9lhzcq-nixpkgs-review-2.10.4
  /nix/store/i18n870vd4llrmml4bbdhrxi2v6f7kkc-perl5.38.2-Authen-SASL-2.1700
  /nix/store/42knfpq1555ixls2qzskmfh5amrv5x00-perl5.38.2-CGI-4.59
  /nix/store/rfjm5lb16c0420z3k7gndj20cvnqz960-perl5.38.2-CGI-Fast-2.16
  /nix/store/500hhsq5nmyx04k8a7l8pqpjmfjgkz4h-perl5.38.2-Digest-HMAC-1.04
  /nix/store/8fgnamk1x5qv5bfsh03n0cv3s73qjpzf-perl5.38.2-FCGI-0.82
  /nix/store/p53f9kd5rg0k6yfw3q9mp32q48lrn6wf-perl5.38.2-FCGI-ProcManager-0.28
  /nix/store/p54x4bd4ary9mdp6nji2577py4r2pda0-perl5.38.2-HTML-TagCloud-0.38
  /nix/store/njjxsha30fsi0bqvzjspv0pl63fymyck-perl5.38.2-IO-Socket-SSL-2.083
  /nix/store/jx0dwd5vw93vjq5mc83hhl16clwi59nl-perl5.38.2-Mozilla-CA-20230821
  /nix/store/aldp5p07jydl75hf180lxmhq3m590aqb-perl5.38.2-Net-SMTP-SSL-1.04
  /nix/store/k1kmdqcs2m4v390w1gikvl8xrbhn68iy-perl5.38.2-Net-SSLeay-1.92
  /nix/store/8g5dd1199m3nm3dw495iz402gq7308id-perl5.38.2-TermReadKey-2.38
  /nix/store/dqmifv8llpk1r951fjzvlgf6gda0znf5-perl5.38.2-libnet-3.15
  /nix/store/isj1mv0h5ww5yg5kx3w3r40kha968iqx-python3.11-argcomplete-3.2.3
copying path '/nix/store/ixfyjbvrvcgjd6pvlmwd837n7gpacpsh-git-2.44.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/500hhsq5nmyx04k8a7l8pqpjmfjgkz4h-perl5.38.2-Digest-HMAC-1.04' from 'https://cache.nixos.org'...
copying path '/nix/store/8fgnamk1x5qv5bfsh03n0cv3s73qjpzf-perl5.38.2-FCGI-0.82' from 'https://cache.nixos.org'...
copying path '/nix/store/p53f9kd5rg0k6yfw3q9mp32q48lrn6wf-perl5.38.2-FCGI-ProcManager-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/p54x4bd4ary9mdp6nji2577py4r2pda0-perl5.38.2-HTML-TagCloud-0.38' from 'https://cache.nixos.org'...
copying path '/nix/store/8g5dd1199m3nm3dw495iz402gq7308id-perl5.38.2-TermReadKey-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/dqmifv8llpk1r951fjzvlgf6gda0znf5-perl5.38.2-libnet-3.15' from 'https://cache.nixos.org'...
copying path '/nix/store/42knfpq1555ixls2qzskmfh5amrv5x00-perl5.38.2-CGI-4.59' from 'https://cache.nixos.org'...
copying path '/nix/store/jx0dwd5vw93vjq5mc83hhl16clwi59nl-perl5.38.2-Mozilla-CA-20230821' from 'https://cache.nixos.org'...
copying path '/nix/store/isj1mv0h5ww5yg5kx3w3r40kha968iqx-python3.11-argcomplete-3.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/k1kmdqcs2m4v390w1gikvl8xrbhn68iy-perl5.38.2-Net-SSLeay-1.92' from 'https://cache.nixos.org'...
copying path '/nix/store/i18n870vd4llrmml4bbdhrxi2v6f7kkc-perl5.38.2-Authen-SASL-2.1700' from 'https://cache.nixos.org'...
copying path '/nix/store/rfjm5lb16c0420z3k7gndj20cvnqz960-perl5.38.2-CGI-Fast-2.16' from 'https://cache.nixos.org'...
copying path '/nix/store/njjxsha30fsi0bqvzjspv0pl63fymyck-perl5.38.2-IO-Socket-SSL-2.083' from 'https://cache.nixos.org'...
copying path '/nix/store/aldp5p07jydl75hf180lxmhq3m590aqb-perl5.38.2-Net-SMTP-SSL-1.04' from 'https://cache.nixos.org'...
copying path '/nix/store/m0xxxwbvmfkpr2xl8xglp6pdcy2b32yr-git-2.44.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0g8hn5vicg6d2dqm4kdwdn6pfq9lhzcq-nixpkgs-review-2.10.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 162, done.
remote: Counting objects: 100% (153/153), done.
remote: Compressing objects: 100% (84/84), done.
remote: Total 162 (delta 86), reused 105 (delta 66), pack-reused 9 (from 1)
Receiving objects: 100% (162/162), 802.39 KiB | 6.58 MiB/s, done.
Resolving deltas: 100% (87/87), completed with 25 local objects.
From https://github.com/NixOS/nixpkgs
   feeff83e610f..1f3453492079  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/nixpkgs 1f3453492079bec1f9da77b4031de6dcaab99bd7
Preparing worktree (detached HEAD 1f3453492079)
Updating files: 100% (43407/43407), done.
HEAD is now at 1f3453492079 Systemd tpm fixes (#343307)
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/nixpkgs nixpkgs-overlays=/tmp/tmppbbmjvj0 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation

$ git merge --no-commit --no-ff 3b2590eee2b057ada39066e536c3a0ebe66d2f8d
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/nixpkgs nixpkgs-overlays=/tmp/tmppbbmjvj0 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
    


Nothing to be built.
$ /nix/store/qplid9wf2bfbl3i7w6xyh0769gz7v3a2-nix-2.18.2/bin/nix-shell --argstr system aarch64-darwin --argstr nixpkgs-path /Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/nixpkgs --argstr nixpkgs-config-path /tmp/tmpolfj_f2w.nix --argstr attrs-path /Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/attrs.nix --nix-path nixpkgs=/Users/philipp/.cache/nixpkgs-review/rev-3b2590eee2b057ada39066e536c3a0ebe66d2f8d/nixpkgs nixpkgs-overlays=/tmp/tmppbbmjvj0 /nix/store/0g8hn5vicg6d2dqm4kdwdn6pfq9lhzcq-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
