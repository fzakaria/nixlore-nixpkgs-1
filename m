From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwu-colors: init at 0.4.0
Date: Fri, 16 May 2025 04:07:05 +0000
Message-ID: <407421.rc2092283755@nixpkgs.nixlore.dev>
In-Reply-To: <407421.patch.90b17462ed9c@nixpkgs.nixlore.dev>
References: <407421@nixpkgs.nixlore.dev> <407421.patch.90b17462ed9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407421#discussion_r2092283755
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uw/uwu-colors/package.nix b/pkgs/by-name/uw/uwu-colors/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "uwu-colors";
> +  version = "0.4.0";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/q60/uwu_colors";
> +    rev = finalAttrs.version;
> +    hash = "sha256-qzqfLTww0m1rv/7oJZrHMk63CtOk4RzY+Owx0oqlVzI=";
> +  };

```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "q60";
    repo = "uwu_colors";
    tag = finalAttrs.version;
    hash = "";
  };
```
