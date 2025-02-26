From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-wallpapers: 1.0.0-alpha.5.1 -> 1.0.0-alpha.6
Date: Wed, 26 Feb 2025 22:16:45 +0000
Message-ID: <385072.rc1972499197@nixpkgs.nixlore.dev>
In-Reply-To: <385072.rc1972494090@nixpkgs.nixlore.dev>
References: <385072@nixpkgs.nixlore.dev> <385072.rc1972494090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385072#discussion_r1972499197
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
> @@ -8,12 +8,12 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "cosmic-wallpapers";
> -    rev = "epoch-${finalAttrs.version}";
> +    tag = "epoch-${finalAttrs.version}";
>      forceFetchGit = true;
>      fetchLFS = true;
>      hash = "sha256-Exrps3DicL/G/g0kbSsCvoFhiJn1k3v8I09GhW7EwNM=";

It doesn't need, it is the same commit
