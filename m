From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: parametrize cudnn
Date: Thu, 04 Jan 2024 00:11:52 +0000
Message-ID: <264710.c1876137888@nixpkgs.nixlore.dev>
In-Reply-To: <264710@nixpkgs.nixlore.dev>
References: <264710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264710#issuecomment-1876137888
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the second thought, it's kind of by design we don't pass internal cudaPackages' attributes as individual arguments: `cudaPackages.overrideScope'` is generally preferred to ensure consistency.
> 
> In this particular case, we could move `cudnnAttribute` up from let-in into the argument list

With the `cudaPackagesGoogle` related changes in place, this seems to be as near as possible to the intent in the initial PR.
