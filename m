From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicep: 0.27.1 -> 0.28.1
Date: Sun, 16 Jun 2024 16:01:04 +0000
Message-ID: <320303.rc1641910750@nixpkgs.nixlore.dev>
In-Reply-To: <320303.patch.78cf5dc91f5c@nixpkgs.nixlore.dev>
References: <320303@nixpkgs.nixlore.dev> <320303.patch.78cf5dc91f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320303#discussion_r1641910750
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -9,15 +9,23 @@
> [...]
>      repo = "bicep";
>      rev = "v${version}";
> -    hash = "sha256-7yEsxKUG2jhki1u5CObdjN4JMnEcAYR+SoGPaNJ+9Fs=";
> +    hash = "sha256-9yWfzYrs7LxVmb+AZUI+G0TQQteJP7gpISJGdY0qKAg=";
>    };
>  
> +  patchPhase = ''
> +    runHook prePatch

FYI `postPatch` would be simpler, no hooks needed, same result.
