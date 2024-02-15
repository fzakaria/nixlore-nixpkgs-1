From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 15 Feb 2024 18:15:13 +0000
Message-ID: <288992.rc1491427378@nixpkgs.nixlore.dev>
In-Reply-To: <288992.patch.29a5680fda42@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.patch.29a5680fda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1491427378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +        url = "https://download.thimeo.com/stereo_tool_cmd_${versionNoPoint}";
> +        hash = "sha256-sk13wj7XvuwTDWWW6tMYHdTV9XjPeHe6hHv2JPBxBLA=";
> +      })
> +    ];
> +  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  # Just copy all sources in a single source folder:
> +  # https://discourse.nixos.org/t/mkderivation-src-as-list-of-filenames/3537/10

```suggestion
```
we don't need that
