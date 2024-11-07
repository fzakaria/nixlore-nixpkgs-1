From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.files-to-prompt: init at 0.4
Date: Thu, 07 Nov 2024 13:54:13 +0000
Message-ID: <349767.rc1832721293@nixpkgs.nixlore.dev>
In-Reply-To: <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
References: <349767@nixpkgs.nixlore.dev> <349767.patch.03160e29dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349767#discussion_r1832721293
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/files-to-prompt/default.nix b/pkgs/development/python-modules/files-to-prompt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ click ];
> +
> +  pythonImportsCheck = [ "files_to_prompt" ];
> +

Could you enable tests with `pytestCheckHook`?
