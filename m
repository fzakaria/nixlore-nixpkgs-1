From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Fri, 05 Jan 2024 07:15:25 +0000
Message-ID: <275620.c1878233431@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1878233431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3*Packages.openpyxl` fails some test (all platforms); most likely also related to libxml2 upgrade, but I failed to find more
  https://hydra.nixos.org/build/245414928/nixlog/2/tail
  _Report says this affects over 200 builds._
