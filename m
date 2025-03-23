From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-kcl: init at 0.9.0
Date: Sun, 23 Mar 2025 11:05:06 +0000
Message-ID: <391282.rc2009079405@nixpkgs.nixlore.dev>
In-Reply-To: <391282.rc2009078671@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev> <391282.rc2009078671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282#discussion_r2009079405
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Kubectl KCL Plugin";
> +    mainProgram = "kubectl-kcl";
> +    homepage = "https://github.com/$kcl-lang/kubectl-kcl";

amended, thanks
