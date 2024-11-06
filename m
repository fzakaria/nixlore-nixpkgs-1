From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Wed, 06 Nov 2024 04:00:13 +0000
Message-ID: <353863.c2458680098@nixpkgs.nixlore.dev>
In-Reply-To: <353863@nixpkgs.nixlore.dev>
References: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863#issuecomment-2458680098
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds on `master` and probably unstable too. Are you using any overrides?

This is a dependency of bambu-studio, which overrides version of boost to 1.79

I guess this is why.

@dsluijk @zhaofengli
