From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-01-18
Date: Thu, 25 Jan 2024 08:28:00 +0000
Message-ID: <281828.c1909645851@nixpkgs.nixlore.dev>
In-Reply-To: <281828@nixpkgs.nixlore.dev>
References: <281828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281828#issuecomment-1909645851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.levenshtein` regressed, blocking a few dozen builds
  https://hydra.nixos.org/build/247364986/nixlog/2/tail
  Perhaps the maintainer @fabaff might have a look?
  https://github.com/NixOS/nixpkgs/pull/283726
