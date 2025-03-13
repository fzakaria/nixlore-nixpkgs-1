From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pulsemeeter: init at 1.2.14
Date: Thu, 13 Mar 2025 04:31:02 +0000
Message-ID: <389421.rc1992760324@nixpkgs.nixlore.dev>
In-Reply-To: <389421.r2680512301@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev> <389421.r2680512301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421#discussion_r1992760324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "pulsemeeter";
> +  version = "1.2.14";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "theRealCarneiro";
> +    repo = "pulsemeeter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
