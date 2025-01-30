From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.tensile: bypass warning from cc-wrapper
Date: Thu, 30 Jan 2025 12:06:10 +0000
Message-ID: <377629.c2624325598@nixpkgs.nixlore.dev>
In-Reply-To: <377629@nixpkgs.nixlore.dev>
References: <377629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377629#issuecomment-2624325598
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now see that rocblas 5 copies the tensile directory into its own output, therefore bypassing the tensile setup hook. I'm not sure anyone uses it so I won't submit a PR, but it should be easy to add the same workaround to rocblas or to set the relevant environment variable via a wrapper, if anyone is interested.
