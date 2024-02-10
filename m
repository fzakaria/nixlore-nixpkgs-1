From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Sat, 10 Feb 2024 15:19:49 +0000
Message-ID: <274837.c1937042256@nixpkgs.nixlore.dev>
In-Reply-To: <274837@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#issuecomment-1937042256
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's my current workaround I use in production. I thought it would be a nice addition to the nixos module. But I did not know about the state of the ensure options.
> 
> Thanks for your Feedback!

It's not a workaround, it's a convergence option you are managing yourself and taking responsibility for.

Putting the convergence option inside of PostgreSQL and letting it unmaintained is the best way to have it shoot the foot of everyone on the long term, that's why we are pushing back.

Until we have better tools to tame the complexity of convergence, e.g. Terraform-style tooling, etc. We cannot reasonably offer those options beyond critical ones and a bunch of them which we can maintain.
