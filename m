From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: init at 0.46.1; elfdeps: init at 0.2.0
Date: Fri, 09 May 2025 14:27:26 +0000
Message-ID: <405570.rc2081805341@nixpkgs.nixlore.dev>
In-Reply-To: <405570.patch.c1468c8f4261@nixpkgs.nixlore.dev>
References: <405570@nixpkgs.nixlore.dev> <405570.patch.c1468c8f4261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405570#discussion_r2081805341
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfdeps/package.nix b/pkgs/by-name/el/elfdeps/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "elfdeps";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-2ZACYS2eCFSOFN2mOWxxRgcc9BUNZ065j0ztDqBSlos=";
> +  };

fetchFromGitHub is preferred unless there is a compelling reason to use Pypi, in that case please add a comment
