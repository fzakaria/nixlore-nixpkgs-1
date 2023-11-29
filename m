From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpspy: init at 0.6.0
Date: Wed, 29 Nov 2023 10:14:34 +0000
Message-ID: <270861.c1831600379@nixpkgs.nixlore.dev>
In-Reply-To: <270861@nixpkgs.nixlore.dev>
References: <270861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270861#issuecomment-1831600379
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about the answer, but from reading the readme of the project it to me looks like a tool that isn't really depends on PHP itself to be installed.
> 
> Does it use any libraries for PHP that is version specific? Because if it isn't we can put it top level below `pkgs/by-name/ph/phpspy` instead.
> 
> If it does use anything that is version specific and that it actually matters if it's built against 8.1, 8.2 or 8.3 when using it this question can be fully ignored.

@etu It does depend on PHP because of this [line](https://github.com/NixOS/nixpkgs/pull/270861/files#diff-5829456f8e544ad28636db15943c7b7527e037d6101c7ec2e5b5bebdb667fd4dR23) which make phpspy use PHP development dependencies.
