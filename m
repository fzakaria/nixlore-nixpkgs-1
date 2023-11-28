From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 09:50:08 +0000
Message-ID: <270525.c1829461549@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829461549
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, enabling AVX2 compiler flags (i.e. no runtime detection) will break it on a CPU that does not support it

I don't think so, we just add gccarch-whatever to `requiredSystemFeatures` and Nix would choose the appropriate remote builder
