From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Sun, 29 Oct 2023 15:17:31 +0000
Message-ID: <263535.c1784141355@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1784141355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] libepoxy regressed on `*-darwin`, blocking ~0.9k builds
  test `cgl_epoxy_api` fails
  https://hydra.nixos.org/build/239598678#tabs-buildsteps
  https://hydra.nixos.org/build/239584561#tabs-buildsteps
  https://github.com/NixOS/nixpkgs/pull/264242
