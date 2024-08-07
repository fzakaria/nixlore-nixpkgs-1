From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Wed, 07 Aug 2024 05:02:03 +0000
Message-ID: <332726.rc1706383973@nixpkgs.nixlore.dev>
In-Reply-To: <332726.rc1706090881@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.rc1706090881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706383973
X-GitHub-Login: natsukium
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

from README
`Concise but fully-featured transformer, complete with a set of promising experimental features from various papers`
