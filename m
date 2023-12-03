From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-01
Date: Sun, 03 Dec 2023 06:20:31 +0000
Message-ID: <271377.c1837383715@nixpkgs.nixlore.dev>
In-Reply-To: <271377@nixpkgs.nixlore.dev>
References: <271377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271377#issuecomment-1837383715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `libkrb5` fails on *-darwin, each with a bit different error message, **blocking ~43k builds**
  https://hydra.nixos.org/build/242992531/nixlog/1/tail
  https://hydra.nixos.org/build/243007717/nixlog/1/tail
  https://github.com/NixOS/nixpkgs/pull/271846
