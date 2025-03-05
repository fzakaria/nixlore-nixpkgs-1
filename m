From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshamble: init at 0.3.9
Date: Wed, 05 Mar 2025 04:46:06 +0000
Message-ID: <386304.rc1980683665@nixpkgs.nixlore.dev>
In-Reply-To: <386304.patch.e5bb833e0e3c@nixpkgs.nixlore.dev>
References: <386304@nixpkgs.nixlore.dev> <386304.patch.e5bb833e0e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386304#discussion_r1980683665
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule (rec {
> +  pname = "sshamble";
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "runZeroInc";
> +    repo = "sshamble";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
