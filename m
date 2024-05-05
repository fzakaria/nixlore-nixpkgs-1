From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: init at 0.1.9-unstable-2024-04-01
Date: Sun, 05 May 2024 19:26:19 +0000
Message-ID: <309342.rc1590394217@nixpkgs.nixlore.dev>
In-Reply-To: <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
References: <309342@nixpkgs.nixlore.dev> <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309342#discussion_r1590394217
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "marzzzello";
> +    repo = "pytr";
> +    rev = "843ba364fb61116effe230a5a65a4116e03e1f34";
> +    hash = "sha256-GQHNk1BaJLLse8eEELwzgJ/c7f1cpbYJFIkWSaT2yhU=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3Packages; [
```
