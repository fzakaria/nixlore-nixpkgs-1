From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Feb 2025 22:39:36 +0000
Message-ID: <385587.rc1974438099@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r1974438099
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hoytech";
> +    repo = "strfry";
> +    rev = "1.0.4";
> +    sha256 = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "hoytech";
    repo = "strfry";
    tag = "1.0.4";
    hash = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg=";
    fetchSubmodules = true;
    leaveDotGit = true;
  };
```
