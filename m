From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filterpath: init at 1.0.1
Date: Fri, 17 May 2024 16:52:28 +0000
Message-ID: <311898.rc1605315616@nixpkgs.nixlore.dev>
In-Reply-To: <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
References: <311898@nixpkgs.nixlore.dev> <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311898#discussion_r1605315616
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = filterpath;
> +  };
> +
> +  doCheck = true;
> +  checkPhase = ''

`runHook preCheck` and `runHook postCheck`.
