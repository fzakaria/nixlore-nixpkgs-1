From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: init at 0.0.10
Date: Sun, 12 May 2024 22:30:42 +0000
Message-ID: <311128.rc1597726744@nixpkgs.nixlore.dev>
In-Reply-To: <311128.patch.a3356bd88a7b@nixpkgs.nixlore.dev>
References: <311128@nixpkgs.nixlore.dev> <311128.patch.a3356bd88a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311128#discussion_r1597726744
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [ pytestCheckHook ];

set `pytestCheckHook` in `nativeCheckInputs`
