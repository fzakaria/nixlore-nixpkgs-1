From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Tue, 16 Jul 2024 06:17:10 +0000
Message-ID: <326141.rc1678815993@nixpkgs.nixlore.dev>
In-Reply-To: <326141.rc1672606611@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.rc1672606611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1678815993
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "test_vision_fitness"
> +  ];
> +
> +  meta = {
> +    description = "Evolution Strategies in JAX";
> +    homepage = "https://github.com/RobertTLange/evosax";
> +    changelog = "https://github.com/RobertTLange/evosax/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

@natsukium should we keep this PR blocked because of this license issue ?
Personally, I would trust the main `LICENSE` file from the repo and move on. I have opened an issue upstream to ask for clarification.
What do you think ?
