From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hap-py: init 0.3.15
Date: Thu, 28 Mar 2024 00:01:23 +0000
Message-ID: <283881.rc1542165516@nixpkgs.nixlore.dev>
In-Reply-To: <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
References: <283881@nixpkgs.nixlore.dev> <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283881#discussion_r1542165516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "hap.py";
> +  version  = "0.3.15";
> +  src = fetchFromGitHub {
> +    owner = "Illumina";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-K8XXhioMGMHw56MKvp0Eo8S6R36JczBzGRaBz035zRQ=";
> +  };

```suggestion
  pname = "hap.py";
  version  = "0.3.15";

  src = fetchFromGitHub {
    owner = "Illumina";
    repo = "hap.py";
    rev = "v${version}";
    sha256 = "sha256-K8XXhioMGMHw56MKvp0Eo8S6R36JczBzGRaBz035zRQ=";
  };

```
