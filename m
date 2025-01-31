From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.tensile: bypass warning from cc-wrapper
Date: Fri, 31 Jan 2025 08:58:32 +0000
Message-ID: <377629.c2626688764@nixpkgs.nixlore.dev>
In-Reply-To: <377629@nixpkgs.nixlore.dev>
References: <377629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377629#issuecomment-2626688764
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed a new commit porting the recent workarounds to ROCm 5. This should be good to go.

> I now see that rocblas 5 copies the tensile directory into its own output, therefore bypassing the tensile setup hook. I'm not sure anyone uses it so I won't submit a PR, but it should be easy to add the same workaround to rocblas or to set the relevant environment variable via a wrapper, if anyone is interested.

@collares I don't think people are still using ROCm 5.7, so I think it might be better to get rid of it.
I opened a PR that does this now: https://github.com/NixOS/nixpkgs/pull/378226
Thanks for doing this anyways, and for your and others work on this PR in general.
