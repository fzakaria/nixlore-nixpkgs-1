From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron-cpp: init at 1.42.1
Date: Wed, 06 Dec 2023 23:22:17 +0000
Message-ID: <268707.rc1418099961@nixpkgs.nixlore.dev>
In-Reply-To: <268707.patch.0889431a75ef@nixpkgs.nixlore.dev>
References: <268707@nixpkgs.nixlore.dev> <268707.patch.0889431a75ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268707#discussion_r1418099961
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    mkdir --parents "$out"
> +    cp --archive --verbose --target-directory="$out" install/*
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

please set `meta.sourceProvenance`
