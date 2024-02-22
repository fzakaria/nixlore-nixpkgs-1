From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb-cxx: init at 0.7.2
Date: Thu, 22 Feb 2024 21:38:14 +0000
Message-ID: <283265.c1960360879@nixpkgs.nixlore.dev>
In-Reply-To: <283265@nixpkgs.nixlore.dev>
References: <283265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283265#issuecomment-1960360879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > aarch64-linux build is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.283265&attempt_id=e23b841d-c933-41ff-9a39-7762d99f5b72)
> 
> fixed now

i think that you can just rebase off current master and the build will succeed without disabling flags. looking at the errors, it seems that gcc 12 is used in aarch64 but default gcc was recently updated to 13 which is what is used on x64.
