From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 26 Mar 2025 21:30:09 +0000
Message-ID: <377785.c2755789468@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2755789468
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to figure out how to get rid of build failures by downgrading errors in GCC14 back to warnings again. 🎉 

I force pushed small fixes here and there and was able to build on `x86_64-linux` and `aarch64-darwin`.

I also tried `aarch64-linux` and got very far (2264/5466 files compiled) but then my setup crashed. I have to try something else.
