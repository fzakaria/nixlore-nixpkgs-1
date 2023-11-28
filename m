From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 10:11:45 +0000
Message-ID: <270525.c1829502162@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829502162
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so, we just add gccarch-whatever to `requiredSystemFeatures` and Nix would choose the appropriate remote builder

The builder should not be a big problem. However, it may not run when someone pulls it from the cache and tries to run it. Having a package fail with "illegal instruction" is not very user friendly.

@SomeoneSerge since you are also working a lot on HPC related topics: would you be interested in mini Zoom conference (possibly January or February)? We could discuss what the biggest needs for Nix-HPC are and what possible solutions there are to address these issues. The Nix-HPC community seems to have grown in the last two years.
