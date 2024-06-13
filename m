From: "medv" <medv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.4 -> 1.1.13
Date: Thu, 13 Jun 2024 11:35:18 +0000
Message-ID: <319240.c2165398853@nixpkgs.nixlore.dev>
In-Reply-To: <319240@nixpkgs.nixlore.dev>
References: <319240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319240#issuecomment-2165398853
X-GitHub-Login: medv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/317957

Take a look at the diff here. You need to generate the hashes.
If you are unaware, you can also wait for 4-5 days and a 1.1.13 PR will be automatically created by @r-ryantm. It is not required to wait for these to be merged, you can use the PR refs / commit hash as an input in your flake - it will only cost you the compilation compute which in the case of bun is little.
