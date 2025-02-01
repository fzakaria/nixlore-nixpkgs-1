From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.octave-kernel: init at 0.36.0
Date: Sat, 01 Feb 2025 22:13:33 +0000
Message-ID: <364327.rc1938355328@nixpkgs.nixlore.dev>
In-Reply-To: <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev> <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327#discussion_r1938355328
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octave-kernel/default.nix b/pkgs/development/python-modules/octave-kernel/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Calysto";
> +    repo = "octave_kernel";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
New parameter for fetching tags
