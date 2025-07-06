From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.polars: 1.27.1 -> 1.31.0
Date: Sun, 06 Jul 2025 06:55:24 +0000
Message-ID: <422638.c3041043866@nixpkgs.nixlore.dev>
In-Reply-To: <422638@nixpkgs.nixlore.dev>
References: <422638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422638#issuecomment-3041043866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to 1.88 is in `master..staging-next` right now, i.e. https://github.com/NixOS/nixpkgs/pull/422427

And this PR is created because the old version won't pass with new rustc apparently (see the Hydra's log).
