From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Tue, 03 Jun 2025 05:16:59 +0000
Message-ID: <403166.rc2122699724@nixpkgs.nixlore.dev>
In-Reply-To: <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2122699724
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +    "test_mime_type_from_response_headers"
> +    "test_pdf_from_file"
> +    "test_image_input_formats"
> +    "test_predictor_save_load"
> +  ];
> +
> +  meta = {
> +    description = "DSPy: The framework for programming—not prompting—language models";

Fixed.
