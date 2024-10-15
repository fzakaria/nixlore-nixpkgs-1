From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-10-12
Date: Tue, 15 Oct 2024 06:23:03 +0000
Message-ID: <348150.c2412995774@nixpkgs.nixlore.dev>
In-Reply-To: <348150@nixpkgs.nixlore.dev>
References: <348150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348150#issuecomment-2412995774
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT https://github.com/NixOS/nixpkgs/pull/330834 only needed adjustments from the custom kernel forks that have multiple variants in one file.

Looking at it closer, backporting it whole would be a breaking change as xanmodKernels is now a function.

We can make it so that the version declaration code is the same though.
