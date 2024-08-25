From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sparsezoo: init at 1.8.1
Date: Sun, 25 Aug 2024 12:18:58 +0000
Message-ID: <337214.rc1730324783@nixpkgs.nixlore.dev>
In-Reply-To: <337214.patch.6cb290f6697a@nixpkgs.nixlore.dev>
References: <337214@nixpkgs.nixlore.dev> <337214.patch.6cb290f6697a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337214#discussion_r1730324783
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-machineid/default.nix b/pkgs/development/python-modules/py-machineid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pythonImportsCheck = [ "machineid" ];
> +
> +  # Tests are not present in Pypi archive
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Get the unique machine ID of any host (without admin privileges";
> +    homepage = "https://pypi.org/project/py-machineid/";

How about citing the GitHub repository?
https://github.com/keygen-sh/py-machineid
