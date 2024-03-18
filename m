From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:20:02 +0000
Message-ID: <295646.rc1528157420@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.3c145a2c80d8@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.3c145a2c80d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528157420
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "craft-archives";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-ZUqMjbOsHwzZyn0NsSTlZTljzagYEirWKEGatXVL43g=";

```suggestion
    hash = "sha256-ZUqMjbOsHwzZyn0NsSTlZTljzagYEirWKEGatXVL43g=";
```
