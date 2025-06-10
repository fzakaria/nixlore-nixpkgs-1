From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Tue, 10 Jun 2025 06:52:40 +0000
Message-ID: <414976.rc2137056880@nixpkgs.nixlore.dev>
In-Reply-To: <414976.patch.cc39a38afb43@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.patch.cc39a38afb43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2137056880
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/
> +
> +    cp package.json package-lock.json $out/

Why is this installed?
