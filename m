From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 09 Feb 2024 22:56:47 +0000
Message-ID: <275730.rc1484875594@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1478506516@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1478506516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1484875594
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +  ];
> +
> +  # Requires network
> +    doCheck = false;

Done.
