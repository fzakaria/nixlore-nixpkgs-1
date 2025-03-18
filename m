From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduit: init at 0.9.3
Date: Tue, 18 Mar 2025 16:58:55 +0000
Message-ID: <390967.rc2001524909@nixpkgs.nixlore.dev>
In-Reply-To: <390967.patch.8701d7668458@nixpkgs.nixlore.dev>
References: <390967@nixpkgs.nixlore.dev> <390967.patch.8701d7668458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390967#discussion_r2001524909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    make test
> +
> +    runHook postInstallCheck
> +  '';
> +  doInstallCheck = true;

Isn't that the default installCheckPhase?
