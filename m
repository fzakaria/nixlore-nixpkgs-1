From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 17:58:59 +0000
Message-ID: <314652.rc1614791849@nixpkgs.nixlore.dev>
In-Reply-To: <314652.r2079093920@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.r2079093920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614791849
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "srec-${version}";
> +  version = "2015-03-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "arkku";
> +    repo = "srec";
> +    rev = "4bf276fd8abc2b3e57ef0e0b7c44dcacd8d810ee";
> +    sha256 = "HnQ64CPOA7m4FkMIRI3bx8kySY6uUihVKlfKYqxufSc=";

```suggestion
    hash = "sha256-HnQ64CPOA7m4FkMIRI3bx8kySY6uUihVKlfKYqxufSc=";
```
