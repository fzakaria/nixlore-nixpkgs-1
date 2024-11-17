From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captum: init at 0.7.0
Date: Sun, 17 Nov 2024 12:36:11 +0000
Message-ID: <356087.rc1845444641@nixpkgs.nixlore.dev>
In-Reply-To: <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
References: <356087@nixpkgs.nixlore.dev> <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356087#discussion_r1845444641
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      "tests/influence/_core/test_tracin_validation.py"
> +      "tests/influence/_core/test_tracin_xor.py"
> +      "tests/insights/test_contribution.py"
> +      "tests/module/test_binary_concrete_stochastic_gates.py"
> +      "tests/module/test_gaussian_stochastic_gates.py"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "tests/attr/test_data_parallel.py"

Can you add a comment explaining why this test fails please ?
