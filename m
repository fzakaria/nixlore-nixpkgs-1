From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Mon, 04 Dec 2023 17:13:52 +0000
Message-ID: <269767.rc1414226659@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1413082883@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1413082883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1414226659
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +    runHook postInstall
> +}
> +
> +if [[ -z "${dontUseHaredoBuild-}" && -z "${buildPhase-}" ]]; then
> +    buildPhase="haredoBuildPhase"
> +fi
> +
> +if [[ -n "${useHaredoCheck-}" && -z "${checkPhase-}" ]]; then

I see. Then I believe It should be explicitly set as it is now.
