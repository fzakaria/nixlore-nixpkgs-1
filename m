From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfourchette: init at 1.2.1
Date: Fri, 04 Jul 2025 02:12:33 +0000
Message-ID: <391076.rc2184141614@nixpkgs.nixlore.dev>
In-Reply-To: <391076.patch.d0a2c88e9cc5@nixpkgs.nixlore.dev>
References: <391076@nixpkgs.nixlore.dev> <391076.patch.d0a2c88e9cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391076#discussion_r2184141614
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "gitfourchette";
> +  version = "1.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jorio";
> +    repo = "gitfourchette";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
