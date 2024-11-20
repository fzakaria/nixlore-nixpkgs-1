From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captum: init at 0.7.0
Date: Wed, 20 Nov 2024 16:34:37 +0000
Message-ID: <356087.rc1850641346@nixpkgs.nixlore.dev>
In-Reply-To: <356087.rc1850640051@nixpkgs.nixlore.dev>
References: <356087@nixpkgs.nixlore.dev> <356087.rc1850640051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356087#discussion_r1850641346
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    "test_softmax_classification_batch_multi_target"
> +    "test_softmax_classification_batch_zero_baseline"
> +  ];
> +
> +  meta = {
> +    description = "Model interpretability and understanding for PyTorch";
> +    homepage = "https://github.com/pytorch/captum";
> +    license = lib.licenses.bsd3;

Zut.... Je corrige ça asap.
