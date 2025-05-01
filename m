From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 17:16:25 +0000
Message-ID: <403166.rc2070543404@nixpkgs.nixlore.dev>
In-Reply-To: <403166.rc2070494677@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.rc2070494677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2070543404
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    "test_pdf_from_file"
> +    "test_image_input_formats"
> +    "test_predictor_save_load"
> +  ];
> +
> +  meta = {
> +    description = "DSPy: The framework for programming—not prompting—language models";
> +    homepage = "https://github.com/stanfordnlp/dspy";

Fixed.
