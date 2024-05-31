From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove buildFHSEnv `name = pname` workarounds
Date: Fri, 31 May 2024 22:53:39 +0000
Message-ID: <316271.c2143073745@nixpkgs.nixlore.dev>
In-Reply-To: <316271@nixpkgs.nixlore.dev>
References: <316271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316271#issuecomment-2143073745
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 316271` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pdfstudio2023
- pdfstudioviewer

  4 packages built:

- beyond-identity
- hover
- pdfstudio2021
- pdfstudio2022

pdfstudio2023 is fixed in https://github.com/NixOS/nixpkgs/pull/316273
pdfstudioviewer fails due to an unstable hash
