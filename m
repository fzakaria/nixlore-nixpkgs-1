From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Mon, 05 Feb 2024 07:52:02 +0000
Message-ID: <286380.rc1477782063@nixpkgs.nixlore.dev>
In-Reply-To: <286380.rc1477722474@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.rc1477722474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1477782063
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,50 +1,63 @@
> [...]
> +      repo = "ATLauncher";
> +      rev = "v${version}";
> +      sha256 = "sha256-9jOvElwb3jmO18MZOFqbB/mF75SdKufZvM1oWLKZDII=";
> +    });
> +    jar = (fetchurl {
> +      url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${version}/ATLauncher-${version}.jar";
> +      hash = "sha256-Y3Xe85Pte55ijIpJubOCfqIodSfpigJte2i/6eYzyO8=";
> +    });

I'm aware that building from source is preferred. I've spent a lot of hours into trying to build this from source; but due to the lack of gradle packages in nixpkgs for reference and a general skill issue, I've not gotten a functioning from-source package yet.
