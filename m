From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Tue, 25 Mar 2025 19:08:17 +0000
Message-ID: <385587.rc2012774951@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2012774951
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "1.0.4";
> +  src = fetchFromGitHub {
> +    owner = "hoytech";
> +    repo = "strfry";
> +    tag = "1.0.4";
> +    hash = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;

```suggestion
```
