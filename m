From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Sat, 21 Sep 2024 05:41:46 +0000
Message-ID: <328669.c2365012800@nixpkgs.nixlore.dev>
In-Reply-To: <328669@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#issuecomment-2365012800
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the frontend source hash changed :/

```
error: hash mismatch in fixed-output derivation '/nix/store/qnmrsbx2zipr5zc7b86c33agfk55x2qd-source.drv':
        likely URL: https://github.com/DependencyTrack/frontend/archive/4.11.6.tar.gz
         specified: sha256-YJ5D7hTLlaAgOXz4nT+eh1n5/OulHCsPCN1LAB+1J8M=
            got:    sha256-RTOJXrdJZqY6/zTMY7eBGXb5rEoKos78ZGVQhE3qIFg=
error: 1 dependencies of derivation '/nix/store/yjdr7lp5l38lms5jzk1jsppd60za07h7-dependency-track-frontend-4.11.6-npm-deps.drv' failed to build
