From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Sun, 24 Nov 2024 13:22:52 +0000
Message-ID: <358490.rc1855449625@nixpkgs.nixlore.dev>
In-Reply-To: <358490.rc1855448140@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.rc1855448140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1855449625
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test-results-parser/default.nix b/pkgs/development/python-modules/test-results-parser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    maturinBuildHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Codecov test results parser";
> +    homepage = "https://github.com/codecov/test-results-parser";
> +    license = licenses.fsl11Asl20;
> +    maintainers = with maintainers; [ veehaitch ];

Done!
