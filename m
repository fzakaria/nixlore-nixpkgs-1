From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.world-bank-data: init at 0.1.4
Date: Sat, 19 Oct 2024 10:29:08 +0000
Message-ID: <347774.rc1807283068@nixpkgs.nixlore.dev>
In-Reply-To: <347774.rc1807255870@nixpkgs.nixlore.dev>
References: <347774@nixpkgs.nixlore.dev> <347774.rc1807255870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347774#discussion_r1807283068
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/world-bank-data/default.nix b/pkgs/development/python-modules/world-bank-data/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cachetools
> +    pandas
> +    requests
> +  ];
> +
> +  doCheck = false;
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

Oops, I think it is because I first enabled the tests, but then all of them needed to do api calls to the internet. So I had to disable them and forgot to remove the hook
