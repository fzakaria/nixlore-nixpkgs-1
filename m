From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datasketch: init at 1.9.0
Date: Sat, 12 Jul 2025 07:12:56 +0000
Message-ID: <424318.rc2202405752@nixpkgs.nixlore.dev>
In-Reply-To: <424318.patch.71d4115e5e0e@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev> <424318.patch.71d4115e5e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318#discussion_r2202405752
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "datasketch";
> +  version = "1.6.5";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "ekzhu";
> +    repo = "datasketch";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
