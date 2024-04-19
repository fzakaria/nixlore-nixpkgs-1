From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Fri, 19 Apr 2024 11:00:12 +0000
Message-ID: <286125.c2066335403@nixpkgs.nixlore.dev>
In-Reply-To: <286125@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#issuecomment-2066335403
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the `protobuf` build failing:
> 
>     * I tried `nix-build -A python3Packages.protobuf --check` on the latest master ([c077b04](https://github.com/NixOS/nixpkgs/commit/c077b043ee73cb0c479c7c8d1d01e42c71a8372f)) and there `protobuf` builds and the tests run through.
> 
>     * I ran `nix-build -A python3Packages.nanobind` on my nanobind branch -> works
> 
> 
> Not sure what the problem overall is and whether it is a problem after all for us or not.
> 
> Is there anything that needs to be fixed from our side before we can merge this package, @NickCao @dotlambda ?

@phiadaarr try `nixpkgs-review pr 286125`
