From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Fri, 11 Apr 2025 20:42:23 +0000
Message-ID: <397794.rc2040274071@nixpkgs.nixlore.dev>
In-Reply-To: <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2040274071
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "gz-cmake";
> +  version = "4.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-cmake";
> +    tag = "gz-cmake4_4.1.1";
> +    sha256 = "sha256-BWgRm+3UW65Cu7TqXtFFG05JlYF52dbpAsIE8aDnJM0=";

```suggestion
    tag = "gz-cmake4_${version}";
    hash = "sha256-BWgRm+3UW65Cu7TqXtFFG05JlYF52dbpAsIE8aDnJM0=";
```
