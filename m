From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-01
Date: Mon, 11 Dec 2023 11:22:09 +0000
Message-ID: <271377.c1849873135@nixpkgs.nixlore.dev>
In-Reply-To: <271377@nixpkgs.nixlore.dev>
References: <271377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271377#issuecomment-1849873135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `plasma5Packages.phonon` on `*-darwin`, blocking ~240 builds
  https://hydra.nixos.org/build/243416145
  https://hydra.nixos.org/build/243454165
  EDIT: oops, that regressed on nixpkgs master already, so it doesn't really belong into this PR's thread
