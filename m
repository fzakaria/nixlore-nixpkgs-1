From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 26 Jul 2024 21:19:02 +0000
Message-ID: <328980.c2253521314@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2253521314
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-opened this draft PR as it seems that using the binary torch package for GPUs works on non NixOS systems using nixhostgl, see https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2253339954

still need more testing on NixOS
