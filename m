From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 18:48:28 +0000
Message-ID: <275730.rc1459545675@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1459267107@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1459267107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1459545675
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +  ];
> +
> +  # Tests need internet
> +  doCheck = false;
> +

Done.
