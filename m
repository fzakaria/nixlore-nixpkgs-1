From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-24.05-darwin blocked due to capacity issues in previous staging cycle
Date: Wed, 04 Dec 2024 12:04:27 +0000
Message-ID: <360028.c2517156886@nixpkgs.nixlore.dev>
In-Reply-To: <360028@nixpkgs.nixlore.dev>
References: <360028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360028#issuecomment-2517156886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stuff is being built now, but [thousands of builds fail newly](https://hydra.nixos.org/eval/1810272?compare=1809820#tabs-now-fail) (transitively) and even the channel [gets blocked](https://hydra.nixos.org/build/281091274) by a failure.
