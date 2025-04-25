From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zconway
Date: Fri, 25 Apr 2025 22:25:15 +0000
Message-ID: <380371.rc2060961352@nixpkgs.nixlore.dev>
In-Reply-To: <380371.patch.24e60e05f55a@nixpkgs.nixlore.dev>
References: <380371@nixpkgs.nixlore.dev> <380371.patch.24e60e05f55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380371#discussion_r2060961352
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zconway/package.nix b/pkgs/by-name/zc/zconway/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "zconway";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CaliOn2";
> +    repo = pname;
> +    rev = "6d54221b8ef2e5ba14dabc619908ca3b784ccdc5";
> +    sha256 = "sha256-vlvyfHdSc3BV8m70ozGZLskFwtbYCd02GucYsbDTNdo=";

```suggestion
    hash = "sha256-vlvyfHdSc3BV8m70ozGZLskFwtbYCd02GucYsbDTNdo=";
```
