From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rke2: add auto-deploying capabilities
Date: Wed, 01 Oct 2025 07:09:01 +0000
Message-ID: <401080.c3355029855@nixpkgs.nixlore.dev>
In-Reply-To: <401080@nixpkgs.nixlore.dev>
References: <401080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401080#issuecomment-3355029855
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be possible with minor adoptions like you said, rke2 and k3s share the same auto deploy controller. I also thought about this but I didn't know if something like this already existed in nixpkgs and where to put the shared module.

At least I am very okay with a shared module and would be happy to review such a PR
