From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 12:30:55 +0000
Message-ID: <278750.c1893649833@nixpkgs.nixlore.dev>
In-Reply-To: <278750@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#issuecomment-1893649833
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> missed that the darwin build is failing. need to add `CXXFLAGS=-std=c++14 -Wno-error=reserved-user-defined-literal` but the `configureFlags` doesn't allow spaces, but the env var does so i guess back to
> 
> `env.CXXFLAGS = "-std=c++14 -Wno-error=reserved-user-defined-literal";`
> 
> which will build on x64 darwin. sorry about that.
> x64 darwin build is failing

@a-n-n-a-l-e-e No worries, should be good now. Thanks.
