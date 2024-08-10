From: "geraldog" <geraldog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 19:10:53 +0000
Message-ID: <332808.rc1712691030@nixpkgs.nixlore.dev>
In-Reply-To: <332808.rc1712601542@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.rc1712601542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712691030
X-GitHub-Login: geraldog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sonic182";
> +    repo = "aiosonic";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-RMkmmXUqzt9Nsx8N+f9Xdbgjt1nd5NuJHs9dzarx8IY=";
> +  };
> +
> +  __darwinAllowLocalNetworking = true;

That was supposed to activate local networking for the tests. Could I get some clarification from you on why this is not allowed?
