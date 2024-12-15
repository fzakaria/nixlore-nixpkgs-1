From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dco-check: init at 0.5.0
Date: Sun, 15 Dec 2024 17:29:57 +0000
Message-ID: <364039.rc1885779598@nixpkgs.nixlore.dev>
In-Reply-To: <364039.patch.a9a71e236410@nixpkgs.nixlore.dev>
References: <364039@nixpkgs.nixlore.dev> <364039.patch.a9a71e236410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364039#discussion_r1885779598
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dco-check/package.nix b/pkgs/by-name/dc/dco-check/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Simple DCO check script to be used in any CI";
> +    homepage = "https://github.com/christophebedard/dco-check";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ embr ];

Eh, sure, why not.
