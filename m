From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 14:49:05 +0000
Message-ID: <378226.c2665936371@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2665936371
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `rocmPackages_5` needs to be removed from these packages as well:

It is fair to do this work in the subsequent PRs, not this one.

For example magma is being handled here: https://github.com/NixOS/nixpkgs/pull/382904 (includes update to rocmPackages_6)

And OpenSYCL is being renamed to AdaptiveCPP in https://github.com/NixOS/nixpkgs/pull/360893 (includes update to rocmPackages_6)
