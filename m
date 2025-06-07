From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libspiel: init at 1.0.3
Date: Sat, 07 Jun 2025 10:10:57 +0000
Message-ID: <372795.rc2133709500@nixpkgs.nixlore.dev>
In-Reply-To: <372795.rc2133706824@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev> <372795.rc2133706824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795#discussion_r2133709500
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speech-provider-piper/package.nix b/pkgs/by-name/sp/speech-provider-piper/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  strictDeps = true;
> +
> +  mesonFlags = [
> +    "-Doffline=true"
> +  ];
> +
> +  env = {
> +    ORT_PREFER_DYNAMIC_LINK = "1";

inspired by https://github.com/NixOS/nixpkgs/pull/364392/files#diff-976605ef57cfc705a3d9475324ea397610994350dadc9e3d79d6cb82cd2fee08R72-R75
