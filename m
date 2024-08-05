From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Mon, 05 Aug 2024 03:08:37 +0000
Message-ID: <284361.rc1703488230@nixpkgs.nixlore.dev>
In-Reply-To: <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703488230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multiqc/default.nix b/pkgs/development/python-modules/multiqc/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "multiqc" ];
> +
> +  meta = {
> +    description = "Aggregate results from bioinformatics analyses across many samples into a single report";
> +    longDescription = ''
> +      MultiQC is a tool to create a single report with interactive plots for multiple bioinformatics analyses across many samples.

Break this at 80-char limit, so that larger lines do not span.
