From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captum: init at 0.7.0
Date: Wed, 20 Nov 2024 14:06:44 +0000
Message-ID: <356087.rc1850379754@nixpkgs.nixlore.dev>
In-Reply-To: <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
References: <356087@nixpkgs.nixlore.dev> <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356087#discussion_r1850379754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      "test_TCAV_x_1_0_1_w_flipped_class_id"
> +      "test_TCAV_x_1_0_a"
> +      "test_TCAV_x_1_0_b"
> +      "test_TCAV_x_1_1_a"
> +      "test_TCAV_x_1_1_b"
> +      "test_TCAV_x_1_1_c"
> +      "test_TCAV_x_1_1_c_concept_order_changed"
> +      "test_TCAV_x_1_1_"

Maybe add `tests/concept/test_tcav.py` to `disabledTestPaths` instead.
Also, could you please report this upstream ?
