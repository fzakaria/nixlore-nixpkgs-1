From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Wed, 04 Sep 2024 21:05:20 +0000
Message-ID: <339136.rc1744484572@nixpkgs.nixlore.dev>
In-Reply-To: <339136.patch.46c1ce890a74@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.patch.46c1ce890a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1744484572
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
> @@ -0,0 +1,15 @@
> [...]
> +  plotly,
> +  pandas,
> +  kaleido,
> +}:
> +
> +runCommand "${kaleido.pname}-tests" {
> +  nativeBuildInputs = [
> +    python3

```suggestion
    python
```
