From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Tue, 12 Aug 2025 13:13:03 +0000
Message-ID: <391587.rc2269805263@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r2269805263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0-unstable-2023-02-13";
> +  src = fetchFromGitHub {
> +    rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
> +    owner = "erikbern";
> +    repo = "git-of-theseus";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "erikbern";
    repo = "git-of-theseus";
    rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
    hash = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
  };
```
we do not need to repeat defaults here
