From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Wed, 01 Nov 2023 06:38:19 +0000
Message-ID: <263149.rc1378442469@nixpkgs.nixlore.dev>
In-Reply-To: <263149.rc1376120033@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.rc1376120033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1378442469
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mstflint/default.nix b/pkgs/tools/misc/mstflint/default.nix
> @@ -4,23 +4,85 @@
> [...]
> +    xz
> +    python3
> +  ];
> +
> +  # tracked upstream at
> +  #  - https://github.com/Mellanox/mstflint/pull/855
> +  #  - https://github.com/Mellanox/mstflint/issues/856
> +  # remove if merged

@nikstur I'm currently testing with the upstream master_devel Branch. I'll notify you, when this PR is ready again.
