From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 06:33:39 +0000
Message-ID: <316901.rc1637626966@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1637381784@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1637381784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1637626966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    lsp-tree-sitter
> +  ];
> +  nativeCheckInputs = [
> +    python3.pkgs.pytestCheckHook
> +  ];
> +  #preCheck = ''
> +  #  cd $out
> +  #'';

> shoud it be removed?

Yes!
