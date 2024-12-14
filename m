From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sla2pdf: init at 0.0.1
Date: Sat, 14 Dec 2024 14:20:05 +0000
Message-ID: <364909.rc1885077935@nixpkgs.nixlore.dev>
In-Reply-To: <364909.patch.5a04e3634938@nixpkgs.nixlore.dev>
References: <364909@nixpkgs.nixlore.dev> <364909.patch.5a04e3634938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364909#discussion_r1885077935
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "sla2pdf";
> +  version = "0.0.1-unstable-2023-05-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "sla2pdf-team";
> +    repo = "sla2pdf";
> +    rev = "1524e6ca490da71eb201ff13bf32ef7206b0e4ef";
> +    sha256 = "sha256-mvZ6Es8TLJmNwdacRJ3Gw5z0nI6xW1igz50yjIFBUds=";

```suggestion
    hash = "sha256-mvZ6Es8TLJmNwdacRJ3Gw5z0nI6xW1igz50yjIFBUds=";
```
