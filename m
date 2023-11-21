From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.redshift-connector: ignore pytest args from setup.cfg; fix build
Date: Tue, 21 Nov 2023 05:46:08 +0000
Message-ID: <268850.c1820279313@nixpkgs.nixlore.dev>
In-Reply-To: <268850@nixpkgs.nixlore.dev>
References: <268850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268850#issuecomment-1820279313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x64-darwin awswrangler [fails](https://github.com/NixOS/nixpkgs/pull/268850/checks?check_run_id=18877439160) because arrow-cpp timed out.
python3.11-redshift-connector build [passes](https://github.com/NixOS/nixpkgs/pull/268850/checks?check_run_id=18875991754)

looks like arrow-cpp x64-darwin is failing on hydra: https://hydra.nixos.org/build/241490806
