From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Thu, 07 Nov 2024 09:37:49 +0000
Message-ID: <353121.rc1832358301@nixpkgs.nixlore.dev>
In-Reply-To: <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev> <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#discussion_r1832358301
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "garrettfoster13";
> +    repo = "sccmhunter";
> +    rev = "7f493d1499fec1a694d949d9de17f25acdb6a0a9";
> +    hash = "sha256-rMkm4SDIiPrlNJWlnwD2td7yzkTNlTzZ3KaiKK5TOfg=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3Packages; [
```

conform the docs and PEP 621.
