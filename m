From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 19 Dec 2023 05:27:35 +0000
Message-ID: <275195.rc1430930300@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1430930300
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "TensorDict is a pytorch dedicated tensor container";
> +    changelog = "https://github.com/pytorch/tensordict/releases/tag/v${version}";
> +    homepage = "https://github.com/pytorch/tensordict";
> +    license = licenses.mit;

Yes, it is an MIT license, but I was confused because it said BSD for PyPI.
https://github.com/pytorch/tensordict/blob/c3caa7612275306ce72697a82d5252681ddae0ab/setup.py#L170
