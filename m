From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:26:27 +0000
Message-ID: <295646.rc1538126677@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.af82eea33edb@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.af82eea33edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538126677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snap-helpers/default.nix b/pkgs/development/python-modules/snap-helpers/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    packaging
> +    pyyaml
> +    setuptools
> +  ];
> +

Please execute tests https://github.com/albertodonato/snap-helpers/tree/main/tests
