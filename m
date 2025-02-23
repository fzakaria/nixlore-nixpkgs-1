From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Sun, 23 Feb 2025 23:57:58 +0000
Message-ID: <356174.rc1966938688@nixpkgs.nixlore.dev>
In-Reply-To: <356174.patch.720170e06206@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.patch.720170e06206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1966938688
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "kubernetes-validate";
> +  version = "1.31.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "willthames";
> +    repo = "kubernetes-validate";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
