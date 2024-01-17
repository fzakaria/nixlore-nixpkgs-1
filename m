From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.10.4 -> 2.12.1, fix build
Date: Wed, 17 Jan 2024 07:01:29 +0000
Message-ID: <281328.rc1454756856@nixpkgs.nixlore.dev>
In-Reply-To: <281328.rc1454498519@nixpkgs.nixlore.dev>
References: <281328@nixpkgs.nixlore.dev> <281328.rc1454498519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281328#discussion_r1454756856
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dep-logic/default.nix b/pkgs/development/python-modules/dep-logic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "pdm-project";
> +    repo = "dep-logic";
> +    rev = version;
> +    hash = "sha256-AFiCNzHlo3BADqbjRBruA80cfM6Ytdb+gReEg5hUmro=";
> +  };
> +
> +  nativeBuildInputs = [ pdm-backend ];
> +

About the `packaging` dependency:
it seemed to build OK without it somehow and then I forgot to add it. Should just every package listed as a dependency always be included?
