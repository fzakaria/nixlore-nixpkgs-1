From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.25.3 -> 1.26.1; python3Packages.pymupdf: 1.25.2 -> 1.26.0
Date: Fri, 06 Jun 2025 13:04:54 +0000
Message-ID: <410552.c2949216619@nixpkgs.nixlore.dev>
In-Reply-To: <410552@nixpkgs.nixlore.dev>
References: <410552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410552#issuecomment-2949216619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it broke on *-darwin, e.g.
https://hydra.nixos.org/build/298923995/nixlog/1/tail
