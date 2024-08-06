From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Tue, 06 Aug 2024 20:43:25 +0000
Message-ID: <332726.rc1706090881@nixpkgs.nixlore.dev>
In-Reply-To: <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706090881
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "x_transformers" ];
> +
> +  meta = {
> +    description = "X-Transformers - Pytorch";

*`meta.description` must: Not start with the package name.*
> meta.attributes: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
