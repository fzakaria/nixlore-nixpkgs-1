From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Sat, 10 Oct 2026 20:53:39 +0000
Message-ID: <391587.rc4239169927@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r4239169927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    progressbar2
> +    pygments
> +    scipy
> +    tqdm
> +    wcmatch
> +  ];
> +
> +  pythonImportsCheck = [ "git_of_theseus" ];

```suggestion
  pythonImportsCheck = [ "git_of_theseus" ];
  
  # No version flag, no python tests
  doCheck = false;
```
