From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-whoami: init at 0.0.46
Date: Sat, 24 May 2025 17:53:56 +0000
Message-ID: <409713.rc2105894432@nixpkgs.nixlore.dev>
In-Reply-To: <409713.patch.f488fe187aa9@nixpkgs.nixlore.dev>
References: <409713@nixpkgs.nixlore.dev> <409713.patch.f488fe187aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409713#discussion_r2105894432
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-whoami/package.nix b/pkgs/by-name/ku/kubectl-whoami/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "kubectl-whoami";
> +  version = "0.0.46";
> +
> +  src = fetchFromGitHub {
> +    owner = "rajatjindal";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Az8H0JL1DkFDj1qhm5lo8Vy5GyP6ubObBqZWHpNm+UQ=";

```suggestion
    repo = "kubectl-whoami";
    tag = "v${version}";
    hash = "sha256-Az8H0JL1DkFDj1qhm5lo8Vy5GyP6ubObBqZWHpNm+UQ=";
```
