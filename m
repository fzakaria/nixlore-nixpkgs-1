From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 16:52:29 +0000
Message-ID: <423777.rc2195500770@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195500770
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-zh3SVHIEDsl4iF8cuvY42XElhcso34DxpQWtTZB/uBI=";
> +  };
> +
> +  build-system = with pyPkgs; [
> +    pytestCheckHook
> +    pythonRelaxDepsHook

```suggestion
```
Not a Python package, just a nix+bash hook, goes to `nativeBuildInputs`
