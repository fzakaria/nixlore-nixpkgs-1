From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Sat, 15 Mar 2025 21:14:26 +0000
Message-ID: <384397.rc1997329927@nixpkgs.nixlore.dev>
In-Reply-To: <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1997329927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/updater.sh b/pkgs/by-name/gr/graphql-language-service-cli/updater.sh
> @@ -0,0 +1,22 @@
> [...]
> +)
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +nix-update graphql-language-service-cli --version $version

Could we use --version-regex instead?
