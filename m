From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 16:12:55 +0000
Message-ID: <309885.rc1595671258@nixpkgs.nixlore.dev>
In-Reply-To: <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1595671258
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  buildInputs = [ pip ];
> +
> +  propagatedBuildInputs = [ python-dateutil ];
> +
> +  pythonImportsCheck = [ "filedate" ];
> +

Could you please add `pytestCheckHook` to `nativeCheckInputs` and enable tests?
