From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ngs-tools, python312Packages.ngs-tools: init at 1.8.5
Date: Wed, 25 Sep 2024 04:29:57 +0000
Message-ID: <344240.rc1774397859@nixpkgs.nixlore.dev>
In-Reply-To: <344240.rc1774246560@nixpkgs.nixlore.dev>
References: <344240@nixpkgs.nixlore.dev> <344240.rc1774246560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344240#discussion_r1774397859
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ setuptools-scm ];
> +  pythonImportsCheck = [ "ngs_tools" ];
> +
> +  meta = {
> +    homepage = "https://github.com/Lioscro/ngs-tools";
> +    description = "Reusable tools for working with next-generation sequencing (NGS) data";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ youhaveme9 ];

Hey @natsukium 
Already created a PR regarding this
https://github.com/NixOS/nixpkgs/pull/343954
