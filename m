From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.3
Date: Sat, 14 Dec 2024 10:56:44 +0000
Message-ID: <354366.rc1885026907@nixpkgs.nixlore.dev>
In-Reply-To: <354366.rc1883559301@nixpkgs.nixlore.dev>
References: <354366@nixpkgs.nixlore.dev> <354366.rc1883559301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354366#discussion_r1885026907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-w"
> +    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"
> +    "-X github.com/openbao/openbao/version.fullVersion=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/openbao $out/bin/bao
> +  '';

Well, we tried!
