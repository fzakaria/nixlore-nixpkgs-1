From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-kcl: init at 0.9.0
Date: Sat, 22 Mar 2025 22:07:09 +0000
Message-ID: <391282.rc2008955938@nixpkgs.nixlore.dev>
In-Reply-To: <391282.rc2008483287@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev> <391282.rc2008483287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282#discussion_r2008955938
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "-X kcl-lang.io/kubectl-kcl/cmd.Version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Kubectl KCL Plugin";
> +    mainProgram = "kubectl-kcl";
> +    homepage = "https://github.com/${src.owner}/${pname}";
> +    changelog = "https://github.com/${src.owner}/${pname}/releases/tag/v${version}";

amended
