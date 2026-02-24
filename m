From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmllint hook 3: the hookening
Date: Tue, 24 Feb 2026 07:53:54 +0000
Message-ID: <318190.rc2845133841@nixpkgs.nixlore.dev>
In-Reply-To: <318190.rc2840666469@nixpkgs.nixlore.dev>
References: <318190@nixpkgs.nixlore.dev> <318190.rc2840666469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318190#discussion_r2845133841
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/qmllint-hook.sh b/pkgs/kde/lib/qmllint-hook.sh
> @@ -0,0 +1,53 @@
> [...]
> +              exit 1
> +          fi
> +      done
> +    fi
> +}
> +
> +if [ -z "${dontQmlLint-}" ]; then
> +    postInstallCheckHooks+=('qmlLintCheck')

Added a guard.
