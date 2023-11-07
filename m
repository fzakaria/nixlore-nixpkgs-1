From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut: init at 2.0.0
Date: Tue, 07 Nov 2023 18:00:49 +0000
Message-ID: <265978.rc1385331622@nixpkgs.nixlore.dev>
In-Reply-To: <265978.rc1385254066@nixpkgs.nixlore.dev>
References: <265978@nixpkgs.nixlore.dev> <265978.rc1385254066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265978#discussion_r1385331622
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut/package.nix b/pkgs/by-name/ut/ut/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cmakeFlags = [
> +    "-DBOOST_UT_ALLOW_CPM_USE=OFF"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "boost-ext";
> +    repo = "ut";
> +    rev = "v${version}";

Done.
