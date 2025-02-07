From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Fri, 07 Feb 2025 22:37:14 +0000
Message-ID: <379891.rc1947282595@nixpkgs.nixlore.dev>
In-Reply-To: <379891.r2602991211@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev> <379891.r2602991211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1947282595
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/julec/package.nix b/pkgs/build-support/julec/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  irCommit = "a274782922e4275c4a036d63acffd3369dbc382f";
> +
> +  src = fetchFromGitHub {
> +    owner = "julelang";
> +    repo = "jule";
> +    rev = "jule${version}";
> +    name = "jule-${version}";
> +    sha256 = "hFWoGeTmfXIPcICWXa5W36QDOk3yB7faORxFaM9shcQ=";

use hash instead of sha256. Also prepend sha256- to string
