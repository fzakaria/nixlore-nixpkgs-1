From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.libomxil-bellagio
Date: Sun, 12 May 2024 07:57:13 +0000
Message-ID: <311001.c2106156528@nixpkgs.nixlore.dev>
In-Reply-To: <311001@nixpkgs.nixlore.dev>
References: <311001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311001#issuecomment-2106156528
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably needs more `-Wno-error=foo` in the nix expression.  (I'm not motivated to maintain this expression.)
