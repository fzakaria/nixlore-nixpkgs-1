From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentofu: plugins not found due to missing registry override
Date: Wed, 07 Feb 2024 09:35:33 +0000
Message-ID: <283015.c1931641044@nixpkgs.nixlore.dev>
In-Reply-To: <283015@nixpkgs.nixlore.dev>
References: <283015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283015#issuecomment-1931641044
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/269106

I've got a draft PR that will drop the terraform registry in favour of just using the provider github repos directly, it'll be simple to include an option to use either `registry.terraform.io` or `registry.opentofu.org` in that PR.

I plan to finish the PR sometime in the next few weeks.
