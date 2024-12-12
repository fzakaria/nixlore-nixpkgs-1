From: "prinzdezibel" <prinzdezibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Enable NixOS cross-compiling from aarch64-linux to x86_64-linux and vice versa
Date: Thu, 12 Dec 2024 08:55:40 +0000
Message-ID: <363935.c2538249555@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935#issuecomment-2538249555
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not very familiar with our disk image or VM tooling, so not much I can review there. Changes to Maturin definitely look good, though :)
> 
> It'd be nice for these commits to be squashed down a bit and split so it's easier for others to review, bisect, etc. You can find our commit conventions [here](https://github.com/NixOS/nixpkgs/blob/139ba5053c9198ab30c4593133dac46cacbfc0d8/pkgs/README.md#commit-conventions) (an example would be `maturin: fix cross compilation`)
> 

@getchoo , @winterqt : Thank you. I've created a smaller PR that only deals with the cross-compiling stuff: https://github.com/NixOS/nixpkgs/pull/364509
