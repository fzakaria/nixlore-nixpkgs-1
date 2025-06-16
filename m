From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] converged-security-suite: init at 2.8.1
Date: Mon, 16 Jun 2025 01:28:22 +0000
Message-ID: <417069.rc2148908293@nixpkgs.nixlore.dev>
In-Reply-To: <417069.patch.6df79a104ac3@nixpkgs.nixlore.dev>
References: <417069@nixpkgs.nixlore.dev> <417069.patch.6df79a104ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417069#discussion_r2148908293
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "converged-security-suite";
> +
> +  version = "2.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "9elements";
> +    repo = "converged-security-suite";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
