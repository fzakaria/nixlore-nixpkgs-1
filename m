From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Wed, 22 Nov 2023 13:24:36 +0000
Message-ID: <269077.c1822766496@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-1822766496
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode I guess this needs something similar to [71a7415](https://github.com/NixOS/nixpkgs/commit/71a741517a6f92acfa17d3ef4ecc2724aaa79f5e)? I don't think it is worth to start backporting this stuff to 23.05 now though.

Yeah, looks like it. That the same error as the other platforms that had compiler-rt issues.

Is it only needed for pkgsLLVM? It doesn’t seem like that logic works anymore for any of the other `useLLVM` platforms.
