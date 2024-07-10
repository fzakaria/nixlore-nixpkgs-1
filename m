From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Wed, 10 Jul 2024 05:23:43 +0000
Message-ID: <316536.c2219587487@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2219587487
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, thanks for checking on that, yea I noticed it too after I `nix flake update`-ed on a project that was using this..... not sure how the distutils thing is affecting Python311 since I thought that removing the library was new in 312. Well anyways that kind of bonks this library until upstream removes dependency on distutils. 

On another note, there is a new library by the creator of undetected-chromedriver, called [nodriver](https://github.com/ultrafunkamsterdam/nodriver) which is a UC alternative that does not rely on chromedriver binary. I will take a look this weekend, if no nix derivation already exists, I will write a quick one to support that library. That way there is at least some alternative that works. I think the library pretty fresh tho, so not sure how fully featured it will be.

Thanks for your patience with the long process of getting this library into nixpkgs. Appreciate your help !!
