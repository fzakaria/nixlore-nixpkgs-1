From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: remove
Date: Mon, 10 Jun 2024 13:41:33 +0000
Message-ID: <318566.rc1633274690@nixpkgs.nixlore.dev>
In-Reply-To: <318566@nixpkgs.nixlore.dev>
References: <318566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318566#discussion_r1633274690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-env/package.nix b/pkgs/by-name/aw/aws-env/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "aws-env";
> +  version = "0.5";
> +  rev = "v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "Droplr";
> +    repo = "aws-env";
> +    inherit rev;

```suggestion

  src = fetchFromGitHub {
    owner = "Droplr";
    repo = "aws-env";
    rev = "v${version}";
```
