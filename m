From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typing-validation: init at 1.2.11
Date: Tue, 26 Mar 2024 05:30:43 +0000
Message-ID: <298613.rc1538616032@nixpkgs.nixlore.dev>
In-Reply-To: <298613.patch.11d1c33c86f9@nixpkgs.nixlore.dev>
References: <298613@nixpkgs.nixlore.dev> <298613.patch.11d1c33c86f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298613#discussion_r1538616032
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "hashberg-io";
> +    repo = "typing-validation";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0scXoAPkx/VBIbNRMtFoRRbmGpC2RzNRmQG4mRXSxrs=";
> +  };
> +
> +  build-system = [
> +    setuptools-scm

```suggestion
    setuptools
    setuptools-scm
    wheel
```
Could you please add other dependencies explicitly?
