From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rq: fix build on darwin
Date: Tue, 30 Apr 2024 06:23:09 +0000
Message-ID: <307790.r2030299464@nixpkgs.nixlore.dev>
In-Reply-To: <307790@nixpkgs.nixlore.dev>
References: <307790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307790#pullrequestreview-2030299464
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing it, could you set the attribute `__darwinAllowLocalNetworking = true;`, please? This will allow the package to build with the sandbox enabled. And target `master` like @leona-ya said, otherwise lgtm
