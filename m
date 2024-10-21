From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Mon, 21 Oct 2024 18:48:03 +0000
Message-ID: <350257.rc1809331199@nixpkgs.nixlore.dev>
In-Reply-To: <350257.r2383061917@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev> <350257.r2383061917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#discussion_r1809331199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server-bin/package.nix b/pkgs/by-name/an/angular-language-server-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      runtimeInputs = [
> +        curl
> +        common-updater-scripts
> +        jq
> +      ];
> +      text = ''
> +        LATEST_VERSION=$(curl -H "Accept: application/vnd.github+json" \
> +          -Ls https://api.github.com/repos/${owner}/${repo}/releases/latest | \

This should optionally take a GITHUB_TOKEN
