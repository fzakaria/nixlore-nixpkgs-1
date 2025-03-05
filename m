From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjavis: init at 0.2.1
Date: Wed, 05 Mar 2025 04:32:13 +0000
Message-ID: <386963.rc1980672126@nixpkgs.nixlore.dev>
In-Reply-To: <386963.patch.b3229208ee54@nixpkgs.nixlore.dev>
References: <386963@nixpkgs.nixlore.dev> <386963.patch.b3229208ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386963#discussion_r1980672126
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjavis/package.nix b/pkgs/by-name/ni/ninjavis/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "ninjavis";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "chagui";
> +    repo = "ninjavis";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
